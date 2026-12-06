<?php

declare(strict_types=1);

namespace Modules\Procurement\Controllers\API\V1;

use App\Core\ApiController;
use App\Enum\ApiErrorCode;
use CodeIgniter\HTTP\ResponseInterface;
use Config\Database;
use Modules\Core\Config\DatabaseConnect;
use Modules\Procurement\Services\ProcurementService;
use Throwable;

class PurchaseApiController extends ApiController
{
    protected $db;

    protected ProcurementService $procurementService;

    public function __construct()
    {
        $dbGroup = config(DatabaseConnect::class);
        $this->db = Database::connect($dbGroup->con);

        $this->procurementService = new ProcurementService();
    }

    /* ------------------------------------------------------------------
     | Helper
     * ----------------------------------------------------------------- */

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

    /**
     * Header + item PO, dibatasi tenant. Dipakai bersama oleh detail/create/update/approve
     * agar bentuk response konsisten.
     */
    private function loadOrderDetail(int $id, array $tenant): ?array
    {
        $order = $this->db->table('purchase_orders po')
            ->select([
                'po.*',
                's.name AS supplier_name',
                's.phone AS supplier_phone',
                's.email AS supplier_email',
                's.address AS supplier_address',
            ])
            // ASUMSI: suppliers punya organization_id. Hapus kondisi ke-2 jika katalog global.
            ->join('suppliers s', 's.id = po.supplier_id AND s.organization_id = po.organization_id', 'left')
            ->where('po.id', $id)
            ->where('po.organization_id', $tenant['organization_id'])
            ->where('po.organization_unit_id', $tenant['organization_unit_id'])
            ->where('po.deleted_at', null)
            ->get()
            ->getRowArray();

        if (!$order) {
            return null;
        }

        $order['items'] = $this->db->table('purchase_order_items poi')
            ->select([
                'poi.*',
                'p.sku',
                'p.name AS product_name',
                'p.barcode',
                'u.name AS unit_name',
                'u.abbreviation AS unit_abbreviation',
                'pu.is_base',
                'pu.is_purchase_unit',
                'pu.is_sale_unit',
            ])
            ->join(
                'products p',
                'p.id = poi.product_id AND p.organization_id = ' . (int) $tenant['organization_id'],
                'left'
            )
            ->join('units u', 'u.id = poi.unit_id', 'left')
            ->join(
                'product_units pu',
                'pu.product_id = poi.product_id AND pu.unit_id = poi.unit_id',
                'left'
            )
            ->where('poi.purchase_order_id', $id)
            ->orderBy('poi.id', 'ASC')
            ->get()
            ->getResultArray();

        return $order;
    }

    /* ------------------------------------------------------------------
     | Endpoint
     * ----------------------------------------------------------------- */

    /**
     * GET /purchase-orders
     * Query: search, status, supplier_id, page, per_page
     */
    public function index()
    {
        try {
            $tenant = $this->procurementService->currentTenant();

            $page = max(1, (int) $this->request->getGet('page'));
            $perPage = min(100, max(1, (int) ($this->request->getGet('per_page') ?: 10)));

            $builder = $this->db->table('purchase_orders po')
                ->select(['po.*', 's.name AS supplier_name'])
                ->join('suppliers s', 's.id = po.supplier_id AND s.organization_id = po.organization_id', 'left')
                ->where('po.organization_id', $tenant['organization_id'])
                ->where('po.organization_unit_id', $tenant['organization_unit_id'])
                ->where('po.deleted_at', null);

            $search = trim((string) $this->request->getGet('search'));
            if ($search !== '') {
                $builder->groupStart()
                    ->like('po.order_number', $search)
                    ->orLike('s.name', $search)
                    ->groupEnd();
            }

            $status = trim((string) $this->request->getGet('status'));
            if ($status !== '') {
                if (!preg_match('/^[a-z_]{1,30}$/', $status)) {
                    return $this->respondError('Status tidak valid.', 400);
                }
                $builder->where('po.status', $status);
            }

            $rawSupplierId = $this->request->getGet('supplier_id');
            if ($rawSupplierId !== null && $rawSupplierId !== '') {
                $supplierId = $this->validId($rawSupplierId);
                if ($supplierId === null) {
                    return $this->respondError('supplier_id tidak valid.', 400);
                }
                $builder->where('po.supplier_id', $supplierId);
            }

            $total = (clone $builder)->countAllResults();
            $totalPages = (int) ceil($total / $perPage);

            $orders = $builder
                ->orderBy('po.id', 'DESC')
                ->limit($perPage, ($page - 1) * $perPage)
                ->get()
                ->getResultArray();

            return $this->apiOk(
                [
                    'items'      => $orders,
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
            return $this->handleException($e, 'Gagal mengambil data Purchase Order.');
        }
    }

    /**
     * GET /purchase-orders/{id}
     */
    public function detail($id = null)
    {
        $id = $this->validId($id);
        if ($id === null) {
            return $this->respondError('ID Purchase Order tidak valid.', 400);
        }

        try {
            $order = $this->loadOrderDetail($id, $this->procurementService->currentTenant());

            if ($order === null) {
                return $this->respondError('Purchase Order tidak ditemukan.', 404);
            }

            return $this->apiOk($order, 'Detail Purchase Order berhasil diambil.');
        } catch (Throwable $e) {
            return $this->handleException($e, 'Gagal mengambil detail Purchase Order.');
        }
    }

    /**
     * POST /purchase-orders
     */
    public function create()
    {
        try {
            $data = $this->getRequestData();
            if ($data === null) {
                return $this->respondError('Payload JSON tidak valid.', 400);
            }

            $userId = $this->procurementService->currentUserId();
            $orderId = $this->procurementService->createPurchaseOrder($data, $userId);

            return $this->apiOk(
                $this->loadOrderDetail($orderId, $this->procurementService->currentTenant()),
                'Purchase Order berhasil dibuat.',
                201
            );
        } catch (Throwable $e) {
            return $this->handleException($e, 'Terjadi kesalahan saat membuat Purchase Order.');
        }
    }

    /**
     * PUT /purchase-orders/{id}
     */
    public function update($id = null)
    {
        $id = $this->validId($id);
        if ($id === null) {
            return $this->respondError('ID Purchase Order tidak valid.', 400);
        }

        try {
            $data = $this->getRequestData();
            if ($data === null) {
                return $this->respondError('Payload JSON tidak valid.', 400);
            }

            $userId = $this->procurementService->currentUserId();
            $this->procurementService->updatePurchaseOrder($id, $data, $userId);

            return $this->apiOk(
                $this->loadOrderDetail($id, $this->procurementService->currentTenant()),
                'Purchase Order berhasil diperbarui.'
            );
        } catch (Throwable $e) {
            return $this->handleException($e, 'Terjadi kesalahan saat memperbarui Purchase Order.');
        }
    }

    /**
     * POST /purchase-orders/{id}/approve   (sesuaikan dengan Routes.php)
     * Transisi draft -> approved.
     *
     * Pasang filter permission di route (mis. procurement.approve);
     * controller ini tidak mengecek permission sendiri.
     */
    public function approve($id = null)
    {
        $id = $this->validId($id);
        if ($id === null) {
            return $this->respondError('ID Purchase Order tidak valid.', 400);
        }

        try {
            $userId = $this->procurementService->currentUserId();
            $this->procurementService->approvePurchaseOrder($id, $userId);

            return $this->apiOk(
                $this->loadOrderDetail($id, $this->procurementService->currentTenant()),
                'Purchase Order berhasil disetujui.'
            );
        } catch (Throwable $e) {
            return $this->handleException($e, 'Terjadi kesalahan saat menyetujui Purchase Order.');
        }
    }

    /**
     * DELETE /purchase-orders/{id}
     */
    public function delete($id = null)
    {
        $id = $this->validId($id);
        if ($id === null) {
            return $this->respondError('ID Purchase Order tidak valid.', 400);
        }

        try {
            $this->procurementService->deletePurchaseOrder($id);

            return $this->apiOk(null, 'Purchase Order berhasil dihapus.');
        } catch (Throwable $e) {
            return $this->handleException($e, 'Terjadi kesalahan saat menghapus Purchase Order.');
        }
    }
}
