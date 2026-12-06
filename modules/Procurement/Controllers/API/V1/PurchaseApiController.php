<?php

declare(strict_types=1);

namespace Modules\Procurement\Controllers\API\V1;

use App\Core\ApiController;
use App\Enum\ApiErrorCode;
use Config\Database;
use CodeIgniter\HTTP\ResponseInterface;
use Modules\Core\Config\DatabaseConnect;
use Modules\Core\Services\OrganizationContextService;
use Modules\Procurement\Models\PurchaseOrderItemModel;
use Modules\Procurement\Models\PurchaseOrderModel;
use Modules\Inventory\Services\InventoryService;
use Modules\Procurement\Services\ProcurementService;
use RuntimeException;
use Throwable;

class PurchaseApiController extends ApiController
{
    protected $db;

    protected ProcurementService $procurementService;
    protected InventoryService $inventoryService;

    protected PurchaseOrderModel $purchaseOrderModel;
    protected PurchaseOrderItemModel $purchaseOrderItemModel;

    protected DatabaseConnect $dbGroup;

    public function __construct()
    {
        $this->dbGroup = config(DatabaseConnect::class);

        $this->db = Database::connect($this->dbGroup->con);

        $this->procurementService = new ProcurementService();
        $this->inventoryService = new InventoryService();

        $this->purchaseOrderModel = new PurchaseOrderModel();
        $this->purchaseOrderItemModel = new PurchaseOrderItemModel();

    }

    /**
     * Adapter error agar seluruh endpoint memakai kontrak ApiController (RFC 9457).
     */
    private function respondError(string $message, int $status): ResponseInterface
    {
        return $this->apiFail(
            ApiErrorCode::fromHttpStatus($status),
            $message,
            statusOverride: $status
        );
    }

    private function currentTenant(): array
    {
        $userId = (int) (service('authResolver')->getAuthenticatedUser()?->id ?? 0);
        if ($userId < 1) {
            throw new RuntimeException('User tidak terautentikasi.');
        }
        $context = (new OrganizationContextService())->getCurrentContext($userId);
        $organizationId = (int) ($context['organization']['id'] ?? 0);
        $unitId = (int) ($context['unit']['id'] ?? 0);
        if ($organizationId < 1 || $unitId < 1) {
            throw new RuntimeException('Konteks organisasi dan unit aktif wajib dipilih.');
        }
        return [
            'organization_id' => $organizationId,
            'organization_unit_id' => $unitId,
        ];
    }

    /*
    |--------------------------------------------------------------------------
    | PURCHASE ORDER
    |--------------------------------------------------------------------------
    */

    /**
     * GET /api/v1/pharmacy/purchase-orders
     *
     * Query:
     * - search
     * - status
     * - supplier_id
     * - page
     * - per_page
     */
    public function index()
    {
        try {
            $page = max(1, (int) $this->request->getGet('page'));

            $perPage = (int) ($this->request->getGet('per_page') ?: 10);
            $perPage = min(100, max(1, $perPage));

            $tenant = $this->currentTenant();
            $builder = $this->db->table('purchase_orders po')
                ->where('po.organization_id', $tenant['organization_id'])
                ->where('po.organization_unit_id', $tenant['organization_unit_id']);

            $builder->select([
                'po.*',
                's.name AS supplier_name',
            ]);

            $builder->join(
                'suppliers s',
                's.id = po.supplier_id',
                'left'
            );

            // Search
            if ($search = trim((string) $this->request->getGet('search'))) {
                $builder->groupStart()
                    ->like('po.order_number', $search)
                    ->orLike('s.name', $search)
                    ->groupEnd();
            }

            // Filter status
            if ($status = $this->request->getGet('status')) {
                $builder->where('po.status', $status);
            }

            // Filter supplier
            if ($supplierId = $this->request->getGet('supplier_id')) {
                $builder->where('po.supplier_id', (int) $supplierId);
            }

            // Count total records without changing the original builder
            $countBuilder = clone $builder;
            $total = $countBuilder->countAllResults();

            // Calculate pagination
            $totalPages = (int) ceil($total / $perPage);
            $offset = ($page - 1) * $perPage;

            // Fetch current page
            $orders = $builder
                ->orderBy('po.id', 'DESC')
                ->limit($perPage, $offset)
                ->get()
                ->getResultArray();

            return $this->apiOk(
                [
                    'items' => $orders,
                    'pagination' => [
                        'page'        => $page,
                        'per_page'    => $perPage,
                        'total'       => $total,
                        'total_pages' => $totalPages,
                        'has_next'    => $page < $totalPages,
                        'has_prev'    => $page > 1,
                    ],
                ],
                'Data Purchase Order berhasil diambil.'
            );
        } catch (Throwable $e) {
            log_message(
                'error',
                '[ProcurementApiController::purchaseOrders] ' . $e->getMessage()
            );

            return $this->respondError(
                'Gagal mengambil data Purchase Order.',
                500
            );
        }
    }

    /**
     * GET /api/v1/pharmacy/purchase-orders/{id}
     */

    public function detail(int $id)
    {

        $id = filter_var($id, FILTER_VALIDATE_INT, [
                'options' => ['min_range' => 1],
            ]);

        if ($id === false) {
            return $this->respondError('ID Purchase Order tidak valid.', 400);
        }

        try {
            $tenant = $this->currentTenant();
            $order = $this->db->table('purchase_orders po')
                ->select([
                    'po.*',
                    's.name AS supplier_name',
                    's.phone AS supplier_phone',
                    's.email AS supplier_email',
                    's.address AS supplier_address',
                ])
                ->join('suppliers s', 's.id = po.supplier_id', 'left')
                ->where('po.id', $id)
                ->where('po.organization_id', $tenant['organization_id'])
                ->where('po.organization_unit_id', $tenant['organization_unit_id'])
                ->get()
                ->getRowArray();

            if (!$order) {
                return $this->respondError(
                    'Purchase Order tidak ditemukan.',
                    404
                );
            }

            $items = $this->db->table('purchase_order_items poi')
                ->select([
                    'poi.*',
                    'p.sku',
                    'p.name AS product_name',
                    'p.barcode',

                    // Informasi satuan transaksi.
                    'u.name AS unit_name',
                    'u.abbreviation AS unit_abbreviation',

                    // Konfigurasi satuan produk.
                    'pu.is_base',
                    'pu.is_purchase_unit',
                    'pu.is_sale_unit',
                ])
                ->join(
                    'products p',
                    'p.id = poi.product_id',
                    'left'
                )
                ->join(
                    'units u',
                    'u.id = poi.unit_id',
                    'left'
                )
                ->join(
                    'product_units pu',
                    'pu.product_id = poi.product_id
                 AND pu.unit_id = poi.unit_id',
                    'left'
                )
                ->where('poi.purchase_order_id', $id)
                ->orderBy('poi.id', 'ASC')
                ->get()
                ->getResultArray();

            $order['items'] = $items;

            return $this->apiOk(
                $order,
                'Detail Purchase Order berhasil diambil.'
            );
        } catch (Throwable $e) {
            log_message(
                'error',
                '[ProcurementApiController::purchaseOrderDetail] ' . $e->getMessage()
            );

            return $this->respondError(
                'Gagal mengambil detail Purchase Order.',
                500
            );
        }
    }

    /**
     * POST /api/v1/pharmacy/purchase-orders
     */
    public function create()
    {
        try {
            $data = $this->getRequestData();

            if ($data === null) {
                return $this->respondError('Payload JSON tidak valid.', 400);
            }

            $orderId = $this->procurementService->createPurchaseOrder(
                $data,
                (int) auth()->id()
            );

            $tenant = $this->currentTenant();
            $order = $this->purchaseOrderModel
                ->where('organization_id', $tenant['organization_id'])
                ->where('organization_unit_id', $tenant['organization_unit_id'])
                ->find($orderId);

            return $this->apiOk(
                $order,
                'Purchase Order berhasil dibuat.',
                201
            );
        } catch (RuntimeException $e) {
            return $this->respondError(
                $e->getMessage(),
                422
            );
        } catch (Throwable $e) {
            log_message('error', '[ProcurementApiController::createPurchaseOrder] ' . $e->getMessage());

            return $this->respondError(
                'Terjadi kesalahan saat membuat Purchase Order.',
                500
            );
        }
    }

    /**
     * PUT /api/v1/pharmacy/procurement-api/updatePurchaseOrder/{id}
     */
    public function update($id = null)
    {
        $id = filter_var($id, FILTER_VALIDATE_INT, [
                'options' => ['min_range' => 1],
            ]);

        if ($id === false) {
            return $this->respondError('ID Purchase Order tidak valid.', 400);
        }

        try {
            $data = $this->getRequestData();

            if ($data === null) {
                return $this->respondError('Payload JSON tidak valid.', 400);
            }

            $this->procurementService->updatePurchaseOrder(
                $id,
                $data,
                (int) auth()->id()
            );

            $tenant = $this->currentTenant();
            $order = $this->purchaseOrderModel
                ->where('organization_id', $tenant['organization_id'])
                ->where('organization_unit_id', $tenant['organization_unit_id'])
                ->find($id);

            return $this->apiOk(
                $order,
                'Purchase Order berhasil diperbarui.'
            );
        } catch (RuntimeException $e) {
            return $this->respondError(
                $e->getMessage(),
                422
            );
        } catch (Throwable $e) {
            log_message(
                'error',
                '[ProcurementApiController::updatePurchaseOrder] ' . $e->getMessage()
            );

            return $this->respondError(
                'Terjadi kesalahan saat memperbarui Purchase Order.',
                500
            );
        }
    }

    /**
     * POST /api/v1/procurement/purchase-api/approve/{id}
     * Transisi draft -> approved.
     */
    public function approve($id = null)
    {
        $id = filter_var($id, FILTER_VALIDATE_INT, [
            'options' => ['min_range' => 1],
        ]);

        if ($id === false) {
            return $this->respondError('ID Purchase Order tidak valid.', 400);
        }

        try {
            $this->procurementService->approvePurchaseOrder(
                $id,
                (int) auth()->id()
            );

            $tenant = $this->currentTenant();
            $order = $this->purchaseOrderModel
                ->where('organization_id', $tenant['organization_id'])
                ->where('organization_unit_id', $tenant['organization_unit_id'])
                ->find($id);

            return $this->apiOk(
                $order,
                'Purchase Order berhasil disetujui.'
            );
        } catch (RuntimeException $e) {
            return $this->respondError($e->getMessage(), 422);
        } catch (Throwable $e) {
            log_message('error', '[PurchaseApiController::approve] ' . $e->getMessage());
            return $this->respondError('Terjadi kesalahan saat menyetujui Purchase Order.', 500);
        }
    }

    /**
     * DELETE /api/v1/pharmacy/procurement-api/deletePurchaseOrder/{id}
     */
    public function delete($id = null)
    {
        $id = filter_var($id, FILTER_VALIDATE_INT, [
                'options' => ['min_range' => 1],
            ]);

        if ($id === false) {
            return $this->respondError('ID Purchase Order tidak valid.', 400);
        }

        try {
            $this->procurementService->deletePurchaseOrder($id);

            return $this->apiOk(
                null,
                'Purchase Order berhasil dihapus.'
            );
        } catch (RuntimeException $e) {
            return $this->respondError(
                $e->getMessage(),
                422
            );
        } catch (Throwable $e) {
            log_message(
                'error',
                '[ProcurementApiController::deletePurchaseOrder] ' . $e->getMessage()
            );

            return $this->respondError(
                'Terjadi kesalahan saat menghapus Purchase Order.',
                500
            );
        }
    }

}
