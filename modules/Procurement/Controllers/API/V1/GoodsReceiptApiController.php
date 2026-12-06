<?php

declare(strict_types=1);

namespace Modules\Procurement\Controllers\API\V1;

use App\Core\ApiController;
use App\Enum\ApiErrorCode;
use CodeIgniter\HTTP\ResponseInterface;
use Config\Database;
use DateTimeImmutable;
use Modules\Core\Config\DatabaseConnect;
use Modules\Core\Services\OrganizationContextService;
use Modules\Procurement\Models\GoodsReceiptItemModel;
use Modules\Procurement\Models\GoodsReceiptModel;
use Modules\Procurement\Models\PurchaseOrderItemModel;
use Modules\Procurement\Models\PurchaseOrderModel;
use Modules\Inventory\Services\InventoryService;
use RuntimeException;
use Throwable;

class GoodsReceiptApiController extends ApiController
{
    protected $db;

    protected InventoryService $inventoryService;

    protected PurchaseOrderModel $purchaseOrderModel;
    protected PurchaseOrderItemModel $purchaseOrderItemModel;

    protected GoodsReceiptModel $goodsReceiptModel;
    protected GoodsReceiptItemModel $goodsReceiptItemModel;
    protected DatabaseConnect $dbGroup;

    public function __construct()
    {
        $this->dbGroup = config(DatabaseConnect::class);

        $this->db = Database::connect($this->dbGroup->con);

        $this->inventoryService = new InventoryService();

        $this->purchaseOrderModel = new PurchaseOrderModel();
        $this->purchaseOrderItemModel = new PurchaseOrderItemModel();

        $this->goodsReceiptModel = new GoodsReceiptModel();
        $this->goodsReceiptItemModel = new GoodsReceiptItemModel();
    }

    /**
     * Adapter lokal untuk meneruskan error ke kontrak RFC 9457 ApiController.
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

    /**
     * GET /api/v1/pharmacy/goods-receipts
     */

    public function index()
    {
        $page = max(1, (int) $this->request->getGet('page'));
        $perPage = (int) ($this->request->getGet('per_page') ?? 10);
        $perPage = max(1, min($perPage, 100));

        $search = trim((string) $this->request->getGet('search'));
        $status = trim((string) $this->request->getGet('status'));
        $purchaseOrderId = (int) $this->request->getGet('purchase_order_id');

        $tenant = $this->currentTenant();
        $builder = $this->db->table('goods_receipts gr')
            ->where('gr.organization_id', $tenant['organization_id'])
            ->where('gr.organization_unit_id', $tenant['organization_unit_id'])
            ->select([
                'gr.*',
                'po.order_number',
                's.name AS supplier_name',
            ])
            ->join(
                'purchase_orders po',
                'po.id = gr.purchase_order_id'
                    . ' AND po.organization_id = gr.organization_id'
                    . ' AND po.organization_unit_id = gr.organization_unit_id',
            )
            ->join(
                'suppliers s',
                's.id = po.supplier_id'
            );

        if ($search !== '') {
            $builder->groupStart()
                ->like('gr.receipt_number', $search)
                ->orLike('po.order_number', $search)
                ->orLike('s.name', $search)
                ->groupEnd();
        }

        if ($status !== '') {
            $builder->where('gr.status', $status);
        }

        if ($purchaseOrderId > 0) {
            $builder->where('gr.purchase_order_id', $purchaseOrderId);
        }

        $countBuilder = clone $builder;
        $total = $countBuilder->countAllResults();

        $totalPages = (int) ceil($total / $perPage);

        $receipts = $builder
            ->orderBy('gr.id', 'DESC')
            ->limit($perPage, ($page - 1) * $perPage)
            ->get()
            ->getResultArray();

        return $this->apiOk([
            'items' => $receipts,
            'pagination' => [
                'page' => $page,
                'per_page' => $perPage,
                'total' => $total,
                'total_pages' => $totalPages,
                'has_next' => $page < $totalPages,
                'has_prev' => $page > 1,
            ],
        ], 'Daftar penerimaan barang berhasil dimuat.');
    }

    public function show($id = null)
    {
        $id = filter_var($id, FILTER_VALIDATE_INT, [
            'options' => ['min_range' => 1],
        ]);

        if ($id === false) {
            return $this->respondError('ID Goods Receipt tidak valid.', 400);
        }

        try {
            $tenant = $this->currentTenant();
            $receipt = $this->db->table('goods_receipts gr')
                ->select([
                    'gr.*',
                    'po.order_number',
                    'po.supplier_id',
                    's.name AS supplier_name',
                    's.phone AS supplier_phone',
                    's.email AS supplier_email',
                    's.address AS supplier_address',
                ])
                ->join(
                    'purchase_orders po',
                    'po.id = gr.purchase_order_id'
                        . ' AND po.organization_id = gr.organization_id'
                        . ' AND po.organization_unit_id = gr.organization_unit_id',
                    'left',
                    false
                )
                ->join('suppliers s', 's.id = po.supplier_id', 'left')
                ->where('gr.id', $id)
                ->where('gr.organization_id', $tenant['organization_id'])
                ->where('gr.organization_unit_id', $tenant['organization_unit_id'])
                ->get()
                ->getRowArray();

            if (! $receipt) {
                return $this->respondError('Goods Receipt tidak ditemukan.', 404);
            }

            $items = $this->db->table('goods_receipt_items gri')
                ->select([
                    'gri.id',
                    'gri.goods_receipt_id',
                    'gri.purchase_order_item_id',
                    'gri.product_id',
                    'gri.quantity_received',
                    'gri.unit_id',
                    'gri.conversion_factor',
                    'gri.quantity_base',
                    'gri.unit_cost',
                    'gri.notes',
                    'poi.quantity AS ordered_quantity',
                    'poi.quantity_base AS ordered_quantity_base',
                    'p.sku',
                    'p.name AS product_name',
                    'u.name AS unit_name',
                    'u.abbreviation AS unit_abbreviation',
                ])
                ->join('purchase_order_items poi', 'poi.id = gri.purchase_order_item_id', 'left')
                ->join('products p', 'p.id = gri.product_id', 'left')
                ->join('units u', 'u.id = gri.unit_id', 'left')
                ->where('gri.goods_receipt_id', $id)
                ->orderBy('gri.id', 'ASC')
                ->get()
                ->getResultArray();

            $receipt['items'] = $items;

            return $this->apiOk(
                $receipt,
                'Detail Goods Receipt berhasil diambil.'
            );
        } catch (Throwable $e) {
            log_message(
                'error',
                '[' . __METHOD__ . '] ' . $e->getMessage()
            );

            return $this->respondError('Gagal mengambil detail Goods Receipt.', 500);
        }
    }

    /**
     * POST /api/v1/pharmacy/goods-receipts
     *
     * Payload:
     * {
     *   "receipt_number": "GR-001",
     *   "purchase_order_id": 1,
     *   "received_date": "2026-11-05",
     *   "supplier_delivery_number": "SJ-001",
     *   "notes": "Penerimaan barang",
     *   "items": [
     *     {
     *       "purchase_order_item_id": 1,
     *       "quantity_received": 100,
     *       "unit_cost": 5000,
     *       "notes": null
     *     }
     *   ]
     * }
     */
    public function createGoodsReceipt()
    {
        $data = $this->getRequestData();

        if ($data === null) {
            return $this->respondError('Payload JSON tidak valid.', 400);
        }

        try {
            $this->validateGoodsReceiptPayload($data);
            $tenant = $this->currentTenant();

            $this->db->transBegin();

            $purchaseOrderId = (int) $data['purchase_order_id'];

            // Parent-first lock order: PO header -> PO items -> GR header -> GR items.
            $purchaseOrder = $this->db->query(
                'SELECT * FROM purchase_orders
                 WHERE id = ? AND organization_id = ? AND organization_unit_id = ?
                 FOR UPDATE',
                [$purchaseOrderId, $tenant['organization_id'], $tenant['organization_unit_id']]
            )->getRowArray();

            if (!$purchaseOrder) {
                throw new RuntimeException('Purchase Order tidak ditemukan.');
            }

            $lockedPurchaseOrderItems = $this->db->query(
                'SELECT id FROM purchase_order_items
                 WHERE purchase_order_id = ?
                 ORDER BY id ASC
                 FOR UPDATE',
                [$purchaseOrderId]
            )->getResultArray();

            if ($lockedPurchaseOrderItems === []) {
                throw new RuntimeException('Purchase Order belum memiliki item.');
            }

            if (!in_array($purchaseOrder['status'], ['approved', 'ordered', 'partial'], true)) {
                throw new RuntimeException(
                    'Goods Receipt hanya dapat dibuat dari Purchase Order yang sudah disetujui atau dipesan.'
                );
            }

            $receiptId = $this->goodsReceiptModel->insert([
                'organization_id' => $tenant['organization_id'],
                'organization_unit_id' => $tenant['organization_unit_id'],
                'receipt_number' => trim($data['receipt_number']),
                'purchase_order_id' => $purchaseOrderId,
                'received_date' => $data['received_date'],
                'supplier_delivery_number' => $data['supplier_delivery_number'] ?? null,
                'status' => 'draft',
                'notes' => $data['notes'] ?? null,
                'created_by' => (int) auth()->id(),
                'updated_by' => (int) auth()->id(),
            ]);

            if (!$receiptId) {
                throw new RuntimeException(
                    'Gagal menyimpan Goods Receipt.'
                );
            }

            foreach ($data['items'] as $item) {
                $purchaseOrderItemId = (int) $item['purchase_order_item_id'];

                $purchaseOrderItem = $this->purchaseOrderItemModel
                    ->where('purchase_order_id', $purchaseOrderId)
                    ->find($purchaseOrderItemId);

                if (!$purchaseOrderItem) {
                    throw new RuntimeException(
                        "Item Purchase Order ID {$purchaseOrderItemId} tidak ditemukan pada PO ini."
                    );
                }

                $quantityReceived = (float) $item['quantity_received'];

                $unitCost = isset($item['unit_cost'])
                    ? (float) $item['unit_cost']
                    : (float) $purchaseOrderItem['unit_cost'];

                if ($quantityReceived <= 0 || $unitCost < 0) {
                    throw new RuntimeException(
                        'Jumlah penerimaan harus positif dan harga tidak boleh negatif.'
                    );
                }

                $itemId = $this->goodsReceiptItemModel->insert([
                    'goods_receipt_id' => $receiptId,
                    'purchase_order_item_id' => $purchaseOrderItemId,
                    'product_id' => (int) $purchaseOrderItem['product_id'],

                    // Satuan diwariskan dari item Purchase Order.
                    'unit_id' => (int) $purchaseOrderItem['unit_id'],
                    'conversion_factor' => (float) $purchaseOrderItem['conversion_factor'],

                    'quantity_received' => $quantityReceived,
                    'unit_cost' => $unitCost,
                    'notes' => $item['notes'] ?? null,
                ]);

                if (!$itemId) {
                    throw new RuntimeException(
                        'Gagal menyimpan detail Goods Receipt.'
                    );
                }
            }

            if ($this->db->transStatus() === false) {
                throw new RuntimeException(
                    'Transaksi Goods Receipt gagal.'
                );
            }

            $this->db->transCommit();

            $receipt = $this->goodsReceiptModel
                ->where('organization_id', $tenant['organization_id'])
                ->where('organization_unit_id', $tenant['organization_unit_id'])
                ->find($receiptId);

            $receipt['items'] = $this->goodsReceiptItemModel
                ->where('goods_receipt_id', $receiptId)
                ->findAll();

            return $this->apiOk(
                $receipt,
                'Goods Receipt berhasil dibuat sebagai draft.',
                201
            );
        } catch (RuntimeException $e) {
            $this->db->transRollback();

            return $this->respondError(
                $e->getMessage(),
                422
            );
        } catch (Throwable $e) {
            $this->db->transRollback();

            log_message('error', '[ProcurementApiController::createGoodsReceipt] ' . $e->getMessage());

            return $this->respondError(
                'Terjadi kesalahan saat membuat Goods Receipt.',
                500
            );
        }
    }

    /**
     * POST /api/v1/pharmacy/goods-receipts/{id}/post
     *
     * Payload:
     * {
     *   "batch_breakdown": {
     *     "1": [
     *       {
     *         "batch_number": "BATCH-001",
     *         "expired_at": "2027-12-31",
     *         "quantity": 60
     *       },
     *       {
     *         "batch_number": "BATCH-002",
     *         "expired_at": "2028-06-30",
     *         "quantity": 40
     *       }
     *     ]
     *   }
     * }
     */
    public function postGoodsReceipt(int $id)
    {
        try {

            $id = filter_var($id, FILTER_VALIDATE_INT, [
                'options' => ['min_range' => 1],
            ]);

            if ($id === false) {
                return $this->respondError('ID Goods Receipt tidak valid.', 400);
            }

            $data = $this->getRequestData();

            if ($data === null) {
                return $this->respondError('Payload JSON tidak valid.', 400);
            }

            $batchBreakdown = $data['batch_breakdown'] ?? null;

            if (!is_array($batchBreakdown) || empty($batchBreakdown)) {
                return $this->respondError(
                    'Rincian batch wajib diisi.',
                    422
                );
            }

            $result = $this->inventoryService->postGoodsReceipt(
                $id,
                $batchBreakdown,
                (int) auth()->id()
            );

            return $this->apiOk(
                $result,
                'Goods Receipt berhasil diposting. Stok dan batch berhasil dicatat.'
            );
        } catch (RuntimeException $e) {
            return $this->respondError(
                $e->getMessage(),
                422
            );
        } catch (Throwable $e) {
            log_message('error', '[ProcurementApiController::postGoodsReceipt] ' . $e->getMessage());

            return $this->respondError(
                'Terjadi kesalahan saat mem-posting Goods Receipt.',
                500
            );
        }
    }

    /*
    |--------------------------------------------------------------------------
    | VALIDATION
    |--------------------------------------------------------------------------
    */

    private function validateGoodsReceiptPayload(array $data): void
    {
        foreach (
            [
                'receipt_number',
                'purchase_order_id',
                'received_date',
                'items',
            ] as $field
        ) {
            if (!isset($data[$field]) || $data[$field] === '') {
                throw new RuntimeException(
                    "Field {$field} wajib diisi."
                );
            }
        }

        if (!is_numeric($data['purchase_order_id']) || (int) $data['purchase_order_id'] <= 0) {
            throw new RuntimeException(
                'Purchase Order ID tidak valid.'
            );
        }

        if (!$this->isValidDate((string) $data['received_date'])) {
            throw new RuntimeException(
                'Format received_date harus YYYY-MM-DD.'
            );
        }

        if (!is_array($data['items']) || count($data['items']) === 0) {
            throw new RuntimeException(
                'Goods Receipt harus memiliki minimal satu item.'
            );
        }

        foreach ($data['items'] as $index => $item) {
            if (!is_array($item)) {
                throw new RuntimeException(
                    "Format item ke-" . ($index + 1) . ' tidak valid.'
                );
            }

            foreach (
                [
                    'purchase_order_item_id',
                    'quantity_received',
                ] as $field
            ) {
                if (!isset($item[$field]) || !is_numeric($item[$field])) {
                    throw new RuntimeException(
                        "Field {$field} pada item ke-" . ($index + 1) . ' tidak valid.'
                    );
                }
            }

            if (
                (int) $item['purchase_order_item_id'] <= 0 ||
                (float) $item['quantity_received'] <= 0
            ) {
                throw new RuntimeException(
                    'ID item PO dan jumlah penerimaan harus lebih besar dari nol.'
                );
            }

            if (
                isset($item['unit_cost']) &&
                (!is_numeric($item['unit_cost']) || (float) $item['unit_cost'] < 0)
            ) {
                throw new RuntimeException(
                    'Harga satuan penerimaan tidak valid.'
                );
            }
        }
    }

    private function isValidDate(string $date): bool
    {
        $parsed = DateTimeImmutable::createFromFormat('!Y-m-d', $date);

        return $parsed !== false
            && $parsed->format('Y-m-d') === $date;
    }

}
