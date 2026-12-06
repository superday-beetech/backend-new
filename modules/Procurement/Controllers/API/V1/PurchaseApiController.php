<?php

declare(strict_types=1);

namespace Modules\Procurement\Controllers\API\V1;

use App\Core\ApiController;
use App\Enum\ApiErrorCode;
use CodeIgniter\HTTP\ResponseInterface;
use Config\Database;
use Modules\Core\Config\DatabaseConnect;
use Modules\Inventory\Services\InventoryService;
use Modules\Procurement\Services\ProcurementService;
use Throwable;

/**
 * Nama method dipertahankan (index, show, createGoodsReceipt, postGoodsReceipt)
 * agar Routes.php tidak perlu berubah.
 *
 * Semua logika bisnis ada di service:
 *  - ProcurementService::createGoodsReceipt()  (draft)
 *  - InventoryService::postGoodsReceipt()      (posting stok)
 *
 * Pasang filter permission di route, terpisah untuk create dan post
 * (post mengubah stok), mis. procurement.gr.create dan procurement.gr.post.
 */
class GoodsReceiptApiController extends ApiController
{
    protected $db;

    protected ProcurementService $procurementService;
    protected InventoryService $inventoryService;

    public function __construct()
    {
        $dbGroup = config(DatabaseConnect::class);
        $this->db = Database::connect($dbGroup->con);

        $this->procurementService = new ProcurementService();
        $this->inventoryService = new InventoryService();
    }

    private function respondError(string $message, int $status): ResponseInterface
    {
        return $this->apiFail(
            ApiErrorCode::fromHttpStatus($status),
            $message,
            statusOverride: $status
        );
    }

    /**
     * Header + item GR, dibatasi tenant.
     * ASUMSI: suppliers punya organization_id (hapus kondisi join ke-2 jika katalog global).
     */
    private function loadReceiptDetail(int $id, array $tenant): ?array
    {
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
                'left'
            )
            ->join('suppliers s', 's.id = po.supplier_id AND s.organization_id = po.organization_id', 'left')
            ->where('gr.id', $id)
            ->where('gr.organization_id', $tenant['organization_id'])
            ->where('gr.organization_unit_id', $tenant['organization_unit_id'])
            ->where('gr.deleted_at', null)
            ->get()
            ->getRowArray();

        if (!$receipt) {
            return null;
        }

        $receipt['items'] = $this->db->table('goods_receipt_items gri')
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

        return $receipt;
    }

    /**
     * GET /goods-receipts
     * Query: search, status, purchase_order_id, page, per_page
     */
    public function index()
    {
        try {
            $tenant = $this->procurementService->currentTenant();

            $page = max(1, (int) $this->request->getGet('page'));
            $perPage = min(100, max(1, (int) ($this->request->getGet('per_page') ?: 10)));

            $builder = $this->db->table('goods_receipts gr')
                ->select(['gr.*', 'po.order_number', 's.name AS supplier_name'])
                ->join(
                    'purchase_orders po',
                    'po.id = gr.purchase_order_id'
                        . ' AND po.organization_id = gr.organization_id'
                        . ' AND po.organization_unit_id = gr.organization_unit_id'
                )
                ->join('suppliers s', 's.id = po.supplier_id AND s.organization_id = po.organization_id', 'left')
                ->where('gr.organization_id', $tenant['organization_id'])
                ->where('gr.organization_unit_id', $tenant['organization_unit_id'])
                ->where('gr.deleted_at', null);

            $search = trim((string) $this->request->getGet('search'));
            if ($search !== '') {
                $builder->groupStart()
                    ->like('gr.receipt_number', $search)
                    ->orLike('po.order_number', $search)
                    ->orLike('s.name', $search)
                    ->groupEnd();
            }

            $status = trim((string) $this->request->getGet('status'));
            if ($status !== '') {
                if (!preg_match('/^[a-z_]{1,30}$/', $status)) {
                    return $this->respondError('Status tidak valid.', 400);
                }
                $builder->where('gr.status', $status);
            }

            $rawPoId = $this->request->getGet('purchase_order_id');
            if ($rawPoId !== null && $rawPoId !== '') {
                $purchaseOrderId = $this->validId($rawPoId);
                if ($purchaseOrderId === null) {
                    return $this->respondError('purchase_order_id tidak valid.', 400);
                }
                $builder->where('gr.purchase_order_id', $purchaseOrderId);
            }

            $total = (clone $builder)->countAllResults();
            $totalPages = (int) ceil($total / $perPage);

            $receipts = $builder
                ->orderBy('gr.id', 'DESC')
                ->limit($perPage, ($page - 1) * $perPage)
                ->get()
                ->getResultArray();

            return $this->apiOk([
                'items'      => $receipts,
                'pagination' => [
                    'page'        => $page,
                    'per_page'    => $perPage,
                    'total'       => $total,
                    'total_pages' => $totalPages,
                    'has_next'    => $page < $totalPages,
                    'has_prev'    => $page > 1,
                ],
            ], 'Daftar penerimaan barang berhasil dimuat.');
        } catch (Throwable $e) {
            return $this->handleException($e, 'Gagal mengambil daftar Goods Receipt.');
        }
    }

    /**
     * GET /goods-receipts/{id}
     */
    public function show($id = null)
    {
        $id = $this->validId($id);
        if ($id === null) {
            return $this->respondError('ID Goods Receipt tidak valid.', 400);
        }

        try {
            $receipt = $this->loadReceiptDetail($id, $this->procurementService->currentTenant());

            if ($receipt === null) {
                return $this->respondError('Goods Receipt tidak ditemukan.', 404);
            }

            return $this->apiOk($receipt, 'Detail Goods Receipt berhasil diambil.');
        } catch (Throwable $e) {
            return $this->handleException($e, 'Gagal mengambil detail Goods Receipt.');
        }
    }

    /**
     * POST /goods-receipts
     *
     * Payload:
     * {
     *   "receipt_number": "GR-001",
     *   "purchase_order_id": 1,
     *   "received_date": "2026-11-05",
     *   "supplier_delivery_number": "SJ-001",
     *   "notes": "Penerimaan barang",
     *   "items": [
     *     { "purchase_order_item_id": 1, "quantity_received": 100, "notes": null }
     *   ]
     * }
     *
     * unit_cost dari client diabaikan: harga selalu mengikuti item PO.
     */
    public function createGoodsReceipt()
    {
        try {
            $data = $this->getRequestData();
            if ($data === null) {
                return $this->respondError('Payload JSON tidak valid.', 400);
            }

            $receiptId = $this->procurementService->createGoodsReceipt($data, $this->requireUserId());

            return $this->apiOk(
                $this->loadReceiptDetail($receiptId, $this->procurementService->currentTenant()),
                'Goods Receipt berhasil dibuat sebagai draft.',
                201
            );
        } catch (Throwable $e) {
            return $this->handleException($e, 'Terjadi kesalahan saat membuat Goods Receipt.');
        }
    }

    /**
     * POST /goods-receipts/{id}/post
     *
     * Payload:
     * {
     *   "batch_breakdown": {
     *     "<id item goods receipt>": [
     *       { "batch_number": "BATCH-001", "expired_at": "2027-12-31", "quantity": 60 },
     *       { "batch_number": "BATCH-002", "expired_at": "2028-06-30", "quantity": 40 }
     *     ]
     *   }
     * }
     *
     * quantity batch memakai satuan Goods Receipt; total per item harus sama dengan
     * quantity_received. expired_at wajib dan harus setelah tanggal penerimaan.
     */
    public function postGoodsReceipt($id = null)
    {
        $id = $this->validId($id);
        if ($id === null) {
            return $this->respondError('ID Goods Receipt tidak valid.', 400);
        }

        try {
            $data = $this->getRequestData();
            if ($data === null) {
                return $this->respondError('Payload JSON tidak valid.', 400);
            }

            $batchBreakdown = $data['batch_breakdown'] ?? null;
            if (!is_array($batchBreakdown) || $batchBreakdown === []) {
                return $this->respondError('Rincian batch wajib diisi.', 422);
            }

            $result = $this->inventoryService->postGoodsReceipt(
                $id,
                $batchBreakdown,
                $this->requireUserId()
            );

            return $this->apiOk(
                $result,
                'Goods Receipt berhasil diposting. Stok dan batch berhasil dicatat.'
            );
        } catch (Throwable $e) {
            return $this->handleException($e, 'Terjadi kesalahan saat mem-posting Goods Receipt.');
        }
    }

    /**
     * DELETE /goods-receipts/{id}   (tambahkan route ini di Routes.php)
     * Soft delete. Hanya GR draft; GR posted ditolak 409.
     */
    public function deleteGoodsReceipt($id = null)
    {
        $id = $this->validId($id);
        if ($id === null) {
            return $this->respondError('ID Goods Receipt tidak valid.', 400);
        }

        try {
            $this->procurementService->deleteGoodsReceipt($id);

            return $this->apiOk(null, 'Goods Receipt berhasil dihapus.');
        } catch (Throwable $e) {
            return $this->handleException($e, 'Terjadi kesalahan saat menghapus Goods Receipt.');
        }
    }
}
