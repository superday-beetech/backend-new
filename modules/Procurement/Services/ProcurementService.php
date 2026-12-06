<?php

declare(strict_types=1);

namespace Modules\Procurement\Services;

use Config\Database;
use Modules\Core\Config\DatabaseConnect;
use Modules\Core\Services\OrganizationContextService;
use Modules\Master\Models\ProductModel;
use Modules\Master\Models\SupplierModel;
use Modules\Master\Services\ProductUnitService;
use Modules\Procurement\Models\PurchaseOrderItemModel;
use Modules\Procurement\Models\PurchaseOrderModel;
use RuntimeException;
use Throwable;

class ProcurementService
{
    protected $db;

    protected SupplierModel $supplierModel;
    protected ProductModel $productModel;
    protected ProductUnitService $productUnitService;
    protected PurchaseOrderModel $purchaseOrderModel;
    protected PurchaseOrderItemModel $purchaseOrderItemModel;

    protected DatabaseConnect $dbGroup;
    private ?array $tenantContext = null;

    public function __construct()
    {
        $this->dbGroup = config(DatabaseConnect::class);

        $this->db = Database::connect($this->dbGroup->con);
        $this->supplierModel = new SupplierModel();
        $this->productModel = new ProductModel();
        $this->productUnitService = new ProductUnitService();

        $this->purchaseOrderModel = new PurchaseOrderModel();
        $this->purchaseOrderItemModel = new PurchaseOrderItemModel();
    }

    private function currentTenant(): array
    {
        if ($this->tenantContext !== null) {
            return $this->tenantContext;
        }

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

        return $this->tenantContext = [
            'organization_id' => $organizationId,
            'organization_unit_id' => $unitId,
        ];
    }

    /**
     * Create Purchase Order.
     */
    public function createPurchaseOrder(
        array $data,
        int $userId
    ): int {
        $this->validatePurchaseOrder($data);
        $tenant = $this->currentTenant();

        $this->db->transBegin();

        try {
            $supplier = $this->supplierModel->find(
                $data['supplier_id']
            );

            if (!$supplier) {
                throw new RuntimeException('Supplier tidak ditemukan.');
            }

            $items = [];
            $subtotal = 0;

            foreach ($data['items'] as $item) {
                $productId = (int) $item['product_id'];
                $unitId = (int) $item['unit_id'];

                $product = $this->productModel->find($productId);

                if (!$product) {
                    throw new RuntimeException(
                        'Produk ID ' . $productId . ' tidak ditemukan.'
                    );
                }

                // Validasi satuan pembelian produk.
                $unit = $this->productUnitService->resolveUnit(
                    $productId,
                    $unitId,
                    'purchase'
                );

                $quantity = (float) $item['quantity'];
                $unitCost = (float) $item['unit_cost'];
                $discount = (float) ($item['discount_amount'] ?? 0);

                $grossAmount = $quantity * $unitCost;

                if ($discount < 0 || $discount > $grossAmount) {
                    throw new RuntimeException(
                        'Diskon item tidak valid.'
                    );
                }

                $lineSubtotal = $grossAmount - $discount;

                $subtotal += $lineSubtotal;

                $items[] = [
                    'product_id'        => $productId,
                    'unit_id'           => $unitId,
                    'conversion_factor' => $unit['conversion_factor'],
                    'quantity'          => $quantity,
                    'unit_cost'         => $unitCost,
                    'discount_amount'   => $discount,
                    'subtotal'          => $lineSubtotal,
                    'notes'             => $item['notes'] ?? null,

                ];
            }

            $discountAmount = (float) (
                $data['discount_amount'] ?? 0
            );

            $taxAmount = (float) (
                $data['tax_amount'] ?? 0
            );

            if (
                $discountAmount < 0 ||
                $discountAmount > $subtotal ||
                $taxAmount < 0
            ) {
                throw new RuntimeException(
                    'Nilai diskon atau pajak tidak valid.'
                );
            }

            $totalAmount = $subtotal
                - $discountAmount
                + $taxAmount;

            $orderId = $this->purchaseOrderModel->insert([
                'order_number'   => $data['order_number'],
                'organization_id' => $tenant['organization_id'],
                'organization_unit_id' => $tenant['organization_unit_id'],
                'supplier_id'    => $data['supplier_id'],
                'purchase_mode'  => $data['purchase_mode'] ?? 'delivery',
                'order_date'     => $data['order_date'],
                'expected_date'  => $data['expected_date'] ?? null,
                'status'         => 'draft',
                'subtotal'       => $subtotal,
                'discount_amount' => $discountAmount,
                'tax_amount'     => $taxAmount,
                'total_amount'   => $totalAmount,
                'notes'          => $data['notes'] ?? null,
                'created_by'     => $userId,
                'updated_by'     => $userId,
            ]);

            if (!$orderId) {
                throw new RuntimeException(
                    'Gagal menyimpan Purchase Order.'
                );
            }

            foreach ($items as $item) {
                $item['purchase_order_id'] = $orderId;

                if (!$this->purchaseOrderItemModel->insert($item)) {
                    throw new RuntimeException(
                        'Gagal menyimpan detail Purchase Order.'
                    );
                }
            }

            $this->commitTransaction();

            return (int) $orderId;
        } catch (Throwable $e) {
            $this->db->transRollback();

            throw $e;
        }
    }

    /**
     * Validate Purchase Order payload.
     */
    private function validatePurchaseOrder(array $data): void
    {
        foreach (['order_number', 'supplier_id', 'order_date', 'items'] as $field) {
            if (
                !isset($data[$field]) ||
                (is_string($data[$field]) && trim($data[$field]) === '') ||
                $data[$field] === ''
            ) {
                throw new RuntimeException(
                    "Field {$field} wajib diisi."
                );
            }
        }

        if (!is_numeric($data['supplier_id']) || (int) $data['supplier_id'] <= 0) {
            throw new RuntimeException('Supplier tidak valid.');
        }

        $purchaseMode = $data['purchase_mode'] ?? 'delivery';
        if (!in_array($purchaseMode, ['delivery', 'pickup'], true)) {
            throw new RuntimeException('Metode pembelian tidak valid.');
        }

        if (!$this->isValidDate($data['order_date'])) {
            throw new RuntimeException('Tanggal order tidak valid.');
        }

        $expectedDate = $data['expected_date'] ?? null;

        if ($expectedDate !== null && $expectedDate !== '') {
            if (!$this->isValidDate($expectedDate)) {
                throw new RuntimeException('Tanggal estimasi tidak valid.');
            }

            if ($expectedDate < $data['order_date']) {
                throw new RuntimeException(
                    'Tanggal estimasi tidak boleh sebelum tanggal order.'
                );
            }
        }

        if (!is_array($data['items']) || count($data['items']) === 0) {
            throw new RuntimeException(
                'Purchase Order harus memiliki minimal satu item.'
            );
        }

        foreach ($data['items'] as $index => $item) {
            if (!is_array($item)) {
                throw new RuntimeException(
                    'Format item Purchase Order tidak valid.'
                );
            }

            foreach (['product_id', 'unit_id', 'quantity', 'unit_cost'] as $field) {
                if (!isset($item[$field]) || !is_numeric($item[$field])) {
                    throw new RuntimeException(
                        "Item " . ($index + 1) . ": {$field} tidak valid."
                    );
                }
            }

            $productId = (float) $item['product_id'];
            $unitId = (float) $item['unit_id'];

            if (
                $unitId <= 0 ||
                floor($unitId) !== $unitId
            ) {
                throw new RuntimeException('Unit ID tidak valid.');
            }
            $quantity = (float) $item['quantity'];
            $unitCost = (float) $item['unit_cost'];
            $discount = (float) ($item['discount_amount'] ?? 0);

            if (
                $productId <= 0 ||
                floor($productId) !== $productId ||
                $unitId <= 0 ||
                floor($unitId) !== $unitId
            ) {
                throw new RuntimeException(
                    'Product ID atau Unit ID tidak valid.'
                );
            }

            if ($quantity <= 0 || $unitCost < 0) {
                throw new RuntimeException(
                    'Quantity harus positif dan harga tidak boleh negatif.'
                );
            }

            if (!is_numeric($item['discount_amount'] ?? 0) || $discount < 0) {
                throw new RuntimeException(
                    'Diskon item tidak valid.'
                );
            }
        }

        $discountAmount = $data['discount_amount'] ?? 0;
        $taxAmount = $data['tax_amount'] ?? 0;

        if (
            !is_numeric($discountAmount) ||
            !is_numeric($taxAmount) ||
            (float) $discountAmount < 0 ||
            (float) $taxAmount < 0
        ) {
            throw new RuntimeException(
                'Nilai diskon atau pajak tidak valid.'
            );
        }
    }

    private function isValidDate(string $date): bool
    {
        $parsed = \DateTime::createFromFormat('!Y-m-d', $date);

        return $parsed !== false && $parsed->format('Y-m-d') === $date;
    }
    /**
     * Update Purchase Order.
     * Hanya PO draft yang dapat diubah.
     */
    public function updatePurchaseOrder(
        int $orderId,
        array $data,
        int $userId
    ): bool {
        $this->validatePurchaseOrder($data);
        $tenant = $this->currentTenant();

        $this->db->transBegin();

        try {
            // Lock header agar tidak berubah bersamaan dengan proses lain.
            $order = $this->db->query(
                'SELECT * FROM purchase_orders
                 WHERE id = ? AND organization_id = ? AND organization_unit_id = ?
                 FOR UPDATE',
                [$orderId, $tenant['organization_id'], $tenant['organization_unit_id']]
            )->getRowArray();

            if (!$order) {
                throw new RuntimeException(
                    'Purchase Order tidak ditemukan.'
                );
            }

            if ($order['status'] !== 'draft') {
                throw new RuntimeException(
                    'Hanya Purchase Order berstatus draft yang dapat diubah.'
                );
            }

            // Lock existing PO lines after the PO header to preserve global lock order.
            $this->db->query(
                'SELECT id FROM purchase_order_items
                 WHERE purchase_order_id = ?
                 ORDER BY id ASC
                 FOR UPDATE',
                [$orderId]
            )->getResultArray();

            // PO yang sudah memiliki penerimaan barang tidak boleh diedit.
            $receiptExists = $this->db->table('goods_receipts')
                ->where('organization_id', $tenant['organization_id'])
                ->where('organization_unit_id', $tenant['organization_unit_id'])
                ->where('purchase_order_id', $orderId)
                ->countAllResults();

            if ($receiptExists > 0) {
                throw new RuntimeException(
                    'Purchase Order sudah memiliki Goods Receipt dan tidak dapat diubah.'
                );
            }

            $supplier = $this->supplierModel->find(
                (int) $data['supplier_id']
            );

            if (!$supplier) {
                throw new RuntimeException(
                    'Supplier tidak ditemukan.'
                );
            }

            $items = [];
            $subtotal = 0;

            foreach ($data['items'] as $item) {
                $productId = (int) $item['product_id'];
                $unitId = (int) $item['unit_id'];

                $product = $this->productModel->find($productId);

                if (!$product) {
                    throw new RuntimeException(
                        'Produk ID ' . $productId . ' tidak ditemukan.'
                    );
                }

                // Validasi satuan pembelian produk.
                $unit = $this->productUnitService->resolveUnit(
                    $productId,
                    $unitId,
                    'purchase'
                );

                $quantity = (float) $item['quantity'];
                $unitCost = (float) $item['unit_cost'];
                $discount = (float) ($item['discount_amount'] ?? 0);

                $grossAmount = $quantity * $unitCost;

                if ($discount < 0 || $discount > $grossAmount) {
                    throw new RuntimeException(
                        'Diskon item tidak valid.'
                    );
                }

                $lineSubtotal = $grossAmount - $discount;
                $subtotal += $lineSubtotal;

                $items[] = [
                    'purchase_order_id' => $orderId,
                    'product_id'        => $productId,
                    'unit_id'           => $unitId,
                    'conversion_factor' => $unit['conversion_factor'],
                    'quantity'          => $quantity,
                    'unit_cost'         => $unitCost,
                    'discount_amount'   => $discount,
                    'subtotal'          => $lineSubtotal,
                    'notes'             => $item['notes'] ?? null,
                ];
            }

            $discountAmount = (float) ($data['discount_amount'] ?? 0);
            $taxAmount = (float) ($data['tax_amount'] ?? 0);

            if (
                $discountAmount < 0 ||
                $discountAmount > $subtotal ||
                $taxAmount < 0
            ) {
                throw new RuntimeException(
                    'Nilai diskon atau pajak tidak valid.'
                );
            }

            $totalAmount = $subtotal - $discountAmount + $taxAmount;

            $updated = $this->purchaseOrderModel->update($orderId, [
                'order_number'    => $data['order_number'],
                'supplier_id'     => (int) $data['supplier_id'],
                'order_date'      => $data['order_date'],
                'expected_date'   => $data['expected_date'] ?? null,
                'subtotal'        => $subtotal,
                'discount_amount' => $discountAmount,
                'tax_amount'      => $taxAmount,
                'purchase_mode'   => $data['purchase_mode'] ?? ($order['purchase_mode'] ?? 'delivery'),
                'total_amount'    => $totalAmount,
                'notes'           => $data['notes'] ?? null,
                'updated_by'      => $userId,
            ]);

            if ($updated === false) {
                throw new RuntimeException(
                    'Gagal memperbarui Purchase Order.'
                );
            }

            // Ganti seluruh detail item dengan data terbaru.
            $this->db->table('purchase_order_items')
                ->where('purchase_order_id', $orderId)
                ->delete();

            foreach ($items as $item) {
                if (!$this->db->table('purchase_order_items')->insert($item)) {
                    throw new RuntimeException(
                        'Gagal memperbarui detail Purchase Order.'
                    );
                }
            }

            if ($this->db->transStatus() === false) {
                throw new RuntimeException(
                    'Transaksi perubahan Purchase Order gagal.'
                );
            }

            $this->db->transCommit();

            return true;
        } catch (Throwable $e) {
            $this->db->transRollback();
            throw $e;
        }
    }

    /**
     * Approve Purchase Order.
     * PO hanya dapat disetujui dari status draft dan harus memiliki item.
     */
    public function approvePurchaseOrder(int $orderId, int $userId): bool
    {
        $tenant = $this->currentTenant();
        $this->db->transBegin();

        try {
            // Global procurement lock order starts with PO header, then PO items.
            $order = $this->db->query(
                'SELECT * FROM purchase_orders
                 WHERE id = ? AND organization_id = ? AND organization_unit_id = ?
                 FOR UPDATE',
                [$orderId, $tenant['organization_id'], $tenant['organization_unit_id']]
            )->getRowArray();

            if (!$order) {
                throw new RuntimeException('Purchase Order tidak ditemukan.');
            }

            if ($order['status'] !== 'draft') {
                throw new RuntimeException('Hanya Purchase Order berstatus draft yang dapat disetujui.');
            }

            $items = $this->db->query(
                'SELECT id FROM purchase_order_items
                 WHERE purchase_order_id = ?
                 ORDER BY id ASC
                 FOR UPDATE',
                [$orderId]
            )->getResultArray();

            if ($items === []) {
                throw new RuntimeException('Purchase Order tidak memiliki item dan tidak dapat disetujui.');
            }

            $updated = $this->purchaseOrderModel->update($orderId, [
                'status' => 'approved',
                'updated_by' => $userId,
            ]);

            if ($updated === false || $this->db->transStatus() === false) {
                throw new RuntimeException('Gagal menyetujui Purchase Order.');
            }

            $this->commitTransaction();
            return true;
        } catch (Throwable $e) {
            $this->db->transRollback();
            throw $e;
        }
    }

    /**
     * Delete Purchase Order.
     * Hanya PO draft tanpa Goods Receipt yang dapat dihapus.
     */
    public function deletePurchaseOrder(int $orderId): bool
    {
        $tenant = $this->currentTenant();
        $this->db->transBegin();

        try {
            $order = $this->db->query(
                'SELECT * FROM purchase_orders
                 WHERE id = ? AND organization_id = ? AND organization_unit_id = ?
                 FOR UPDATE',
                [$orderId, $tenant['organization_id'], $tenant['organization_unit_id']]
            )->getRowArray();

            if (!$order) {
                throw new RuntimeException(
                    'Purchase Order tidak ditemukan.'
                );
            }

            if ($order['status'] !== 'draft') {
                throw new RuntimeException(
                    'Hanya Purchase Order berstatus draft yang dapat dihapus.'
                );
            }

            // Lock PO lines after the header before checking/deleting child records.
            $this->db->query(
                'SELECT id FROM purchase_order_items
                 WHERE purchase_order_id = ?
                 ORDER BY id ASC
                 FOR UPDATE',
                [$orderId]
            )->getResultArray();

            $receiptExists = $this->db->table('goods_receipts')
                ->where('organization_id', $tenant['organization_id'])
                ->where('organization_unit_id', $tenant['organization_unit_id'])
                ->where('purchase_order_id', $orderId)
                ->countAllResults();

            if ($receiptExists > 0) {
                throw new RuntimeException(
                    'Purchase Order sudah memiliki Goods Receipt dan tidak dapat dihapus.'
                );
            }

            $this->db->table('purchase_order_items')
                ->where('purchase_order_id', $orderId)
                ->delete();

            $this->db->table('purchase_orders')
                ->where('id', $orderId)
                ->where('organization_id', $tenant['organization_id'])
                ->where('organization_unit_id', $tenant['organization_unit_id'])
                ->delete();

            if ($this->db->transStatus() === false) {
                throw new RuntimeException(
                    'Gagal menghapus Purchase Order.'
                );
            }

            $this->db->transCommit();

            return true;
        } catch (Throwable $e) {
            $this->db->transRollback();
            throw $e;
        }
    }

    private function commitTransaction(): void
    {
        if ($this->db->transStatus() === false) {
            throw new RuntimeException(
                'Transaksi Purchase Order gagal.'
            );
        }

        if (!$this->db->transCommit()) {
            throw new RuntimeException(
                'Gagal melakukan commit transaksi Purchase Order.'
            );
        }
    }
}


/**
 *
 * $data = [
    'order_number' => 'PO-2026-0001',
    'supplier_id'  => 1,
    'order_date'   => date('Y-m-d'),
    'expected_date'=> date('Y-m-d', strtotime('+3 days')),

    'discount_amount' => 10000,
    'tax_amount'      => 0,

    'items' => [
        [
            'product_id' => 1,
            'quantity'   => 10,
            'unit_cost'  => 25000,
        ],
        [
            'product_id' => 2,
            'quantity'   => 5,
            'unit_cost'  => 40000,
        ],
    ],
];

$service = new ProcurementService();

$orderId = $service->createPurchaseOrder(
    $data,
    auth()->id()
);
 */
