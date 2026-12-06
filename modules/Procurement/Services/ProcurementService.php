<?php

declare(strict_types=1);

namespace Modules\Procurement\Services;

use CodeIgniter\Database\Exceptions\DatabaseException;
use Config\Database;
use DateTime;
use Modules\Core\Config\DatabaseConnect;
use Modules\Core\Exceptions\DomainException;
use Modules\Core\Services\OrganizationContextService;
use Modules\Master\Models\ProductModel;
use Modules\Master\Models\SupplierModel;
use Modules\Master\Services\ProductUnitService;
use Modules\Procurement\Models\PurchaseOrderItemModel;
use Modules\Procurement\Models\PurchaseOrderModel;
use RuntimeException;
use Throwable;

/**
 * Catatan arsitektur:
 * - Semua kegagalan bisnis memakai Modules\Core\Exceptions\DomainException
 *   (pesan aman ke client, diproses ApiController::handleException()).
 * - Exception lain (DB/bug) tidak pernah dikirim ke client.
 * - Nilai uang/qty dihitung dengan bcmath (string), bukan float.
 * - Pastikan semua model di bawah memakai DB group yang SAMA dengan $this->db,
 *   supaya transaksi benar-benar mencakup seluruh query.
 */
class ProcurementService
{
    private const MAX_ITEMS   = 200;
    private const QTY_SCALE   = 4;
    private const COST_SCALE  = 4;
    private const MONEY_SCALE = 2;

    /** Aktifkan jika pembuat PO tidak boleh meng-approve PO-nya sendiri. */
    protected bool $enforceSeparateApprover = false;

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

    /* ------------------------------------------------------------------
     | Konteks user & tenant (public agar controller memakai sumber yang sama)
     * ----------------------------------------------------------------- */

    public function currentUserId(): int
    {
        $userId = (int) (service('authResolver')->getAuthenticatedUser()?->id ?? 0);

        if ($userId < 1) {
            throw DomainException::unauthorized('User tidak terautentikasi.');
        }

        return $userId;
    }

    /**
     * @return array{organization_id:int, organization_unit_id:int}
     */
    public function currentTenant(): array
    {
        if ($this->tenantContext !== null) {
            return $this->tenantContext;
        }

        $context = (new OrganizationContextService())->getCurrentContext($this->currentUserId());
        $organizationId = (int) ($context['organization']['id'] ?? 0);
        $unitId = (int) ($context['unit']['id'] ?? 0);

        if ($organizationId < 1 || $unitId < 1) {
            throw DomainException::forbidden('Konteks organisasi dan unit aktif wajib dipilih.');
        }

        return $this->tenantContext = [
            'organization_id'      => $organizationId,
            'organization_unit_id' => $unitId,
        ];
    }

    /* ------------------------------------------------------------------
     | Use case
     * ----------------------------------------------------------------- */

    public function createPurchaseOrder(array $data, int $userId): int
    {
        $data = $this->validatePurchaseOrder($data);
        $tenant = $this->currentTenant();

        return $this->transactional(function () use ($data, $tenant, $userId): int {
            $this->assertOrderNumberAvailable($data['order_number'], $tenant);
            $this->assertSupplierExists($data['supplier_id'], $tenant);
            $calc = $this->buildLines($data, $tenant);

            $orderId = $this->purchaseOrderModel->insert([
                'order_number'         => $data['order_number'],
                'organization_id'      => $tenant['organization_id'],
                'organization_unit_id' => $tenant['organization_unit_id'],
                'supplier_id'          => $data['supplier_id'],
                'purchase_mode'        => $data['purchase_mode'] ?? 'delivery',
                'order_date'           => $data['order_date'],
                'expected_date'        => $data['expected_date'],
                'status'               => 'draft',
                'subtotal'             => $calc['subtotal'],
                'discount_amount'      => $calc['discount_amount'],
                'tax_amount'           => $calc['tax_amount'],
                'total_amount'         => $calc['total_amount'],
                'notes'                => $data['notes'],
                'created_by'           => $userId,
                'updated_by'           => $userId,
            ]);

            if (!$orderId) {
                $this->failWrite('Gagal menyimpan Purchase Order.');
            }

            $this->insertLines((int) $orderId, $calc['lines']);

            return (int) $orderId;
        });
    }

    /**
     * Hanya PO draft tanpa Goods Receipt yang dapat diubah.
     */
    public function updatePurchaseOrder(int $orderId, array $data, int $userId): bool
    {
        $data = $this->validatePurchaseOrder($data);
        $tenant = $this->currentTenant();

        return $this->transactional(function () use ($orderId, $data, $tenant, $userId): bool {
            // Urutan lock global: header PO -> item PO.
            $order = $this->lockOrder($orderId, $tenant);
            $this->assertDraft($order, 'diubah');
            $this->lockItems($orderId);
            $this->assertNoReceipt($orderId, $tenant, 'diubah');

            $this->assertOrderNumberAvailable($data['order_number'], $tenant, $orderId);
            $this->assertSupplierExists($data['supplier_id'], $tenant);
            $calc = $this->buildLines($data, $tenant);

            $updated = $this->purchaseOrderModel->update($orderId, [
                'order_number'    => $data['order_number'],
                'supplier_id'     => $data['supplier_id'],
                'order_date'      => $data['order_date'],
                'expected_date'   => $data['expected_date'],
                'purchase_mode'   => $data['purchase_mode'] ?? ($order['purchase_mode'] ?? 'delivery'),
                'subtotal'        => $calc['subtotal'],
                'discount_amount' => $calc['discount_amount'],
                'tax_amount'      => $calc['tax_amount'],
                'total_amount'    => $calc['total_amount'],
                'notes'           => $data['notes'],
                'updated_by'      => $userId,
            ]);

            if ($updated === false) {
                $this->failWrite('Gagal memperbarui Purchase Order.');
            }

            // Ganti seluruh detail dengan data terbaru.
            $this->db->table('purchase_order_items')
                ->where('purchase_order_id', $orderId)
                ->delete();

            $this->insertLines($orderId, $calc['lines']);

            return true;
        });
    }

    /**
     * Transisi draft -> approved. PO harus punya item.
     */
    public function approvePurchaseOrder(int $orderId, int $userId): bool
    {
        $tenant = $this->currentTenant();

        return $this->transactional(function () use ($orderId, $tenant, $userId): bool {
            $order = $this->lockOrder($orderId, $tenant);
            $this->assertDraft($order, 'disetujui');

            if ($this->enforceSeparateApprover && (int) ($order['created_by'] ?? 0) === $userId) {
                throw DomainException::conflict('Pembuat Purchase Order tidak dapat menyetujui PO-nya sendiri.');
            }

            if ($this->lockItems($orderId) === []) {
                throw DomainException::conflict('Purchase Order tidak memiliki item dan tidak dapat disetujui.');
            }

            $updated = $this->purchaseOrderModel->update($orderId, [
                'status'     => 'approved',
                'updated_by' => $userId,
            ]);

            if ($updated === false) {
                $this->failWrite('Gagal menyetujui Purchase Order.');
            }

            return true;
        });
    }

    /**
     * Hanya PO draft tanpa Goods Receipt yang dapat dihapus.
     * TODO: pertimbangkan soft delete / status 'cancelled' demi audit trail.
     */
    public function deletePurchaseOrder(int $orderId): bool
    {
        $tenant = $this->currentTenant();
        $userId = $this->currentUserId();

        return $this->transactional(function () use ($orderId, $tenant, $userId): bool {
            $order = $this->lockOrder($orderId, $tenant);
            $this->assertDraft($order, 'dihapus');
            $this->lockItems($orderId);
            $this->assertNoReceipt($orderId, $tenant, 'dihapus');

            $this->db->table('purchase_order_items')
                ->where('purchase_order_id', $orderId)
                ->delete();

            $this->db->table('purchase_orders')
                ->where('id', $orderId)
                ->where('organization_id', $tenant['organization_id'])
                ->where('organization_unit_id', $tenant['organization_unit_id'])
                ->delete();

            log_message('notice', sprintf(
                '[Procurement] PO #%d (%s) dihapus oleh user %d (org %d, unit %d).',
                $orderId,
                $order['order_number'] ?? '-',
                $userId,
                $tenant['organization_id'],
                $tenant['organization_unit_id']
            ));

            return true;
        });
    }

    /* ------------------------------------------------------------------
     | Transaksi
     * ----------------------------------------------------------------- */

    private function transactional(callable $callback): mixed
    {
        $this->db->transBegin();

        try {
            $result = $callback();

            if ($this->db->transStatus() === false) {
                throw new RuntimeException('Transaksi Purchase Order gagal.');
            }

            if (!$this->db->transCommit()) {
                throw new RuntimeException('Gagal melakukan commit transaksi Purchase Order.');
            }

            return $result;
        } catch (Throwable $e) {
            $this->db->transRollback();

            // Duplicate key (mis. unique index order_number) -> 409, bukan 500.
            if ($e instanceof DatabaseException && (int) $e->getCode() === 1062) {
                throw new DomainException('Nomor Purchase Order sudah digunakan.', 409, [], null, $e);
            }

            throw $e;
        }
    }

    /**
     * Dipakai saat DBDebug=false (query gagal mengembalikan false, bukan exception).
     */
    private function failWrite(string $message): never
    {
        if ((int) ($this->db->error()['code'] ?? 0) === 1062) {
            throw DomainException::conflict('Nomor Purchase Order sudah digunakan.');
        }

        throw new RuntimeException($message);
    }

    /* ------------------------------------------------------------------
     | Lock & guard
     * ----------------------------------------------------------------- */

    private function lockOrder(int $orderId, array $tenant): array
    {
        $order = $this->db->query(
            'SELECT * FROM purchase_orders
             WHERE id = ? AND organization_id = ? AND organization_unit_id = ?
             FOR UPDATE',
            [$orderId, $tenant['organization_id'], $tenant['organization_unit_id']]
        )->getRowArray();

        if (!$order) {
            throw DomainException::notFound('Purchase Order tidak ditemukan.');
        }

        return $order;
    }

    private function lockItems(int $orderId): array
    {
        return $this->db->query(
            'SELECT id FROM purchase_order_items
             WHERE purchase_order_id = ?
             ORDER BY id ASC
             FOR UPDATE',
            [$orderId]
        )->getResultArray();
    }

    private function assertDraft(array $order, string $action): void
    {
        if (($order['status'] ?? null) !== 'draft') {
            throw DomainException::conflict(
                "Hanya Purchase Order berstatus draft yang dapat {$action}."
            );
        }
    }

    private function assertNoReceipt(int $orderId, array $tenant, string $action): void
    {
        $count = $this->db->table('goods_receipts')
            ->where('organization_id', $tenant['organization_id'])
            ->where('organization_unit_id', $tenant['organization_unit_id'])
            ->where('purchase_order_id', $orderId)
            ->countAllResults();

        if ($count > 0) {
            throw DomainException::conflict(
                "Purchase Order sudah memiliki Goods Receipt dan tidak dapat {$action}."
            );
        }
    }

    /**
     * Pre-check ramah. Penjaga sebenarnya adalah UNIQUE INDEX
     * (organization_id, order_number) di database.
     */
    private function assertOrderNumberAvailable(string $number, array $tenant, ?int $exceptId = null): void
    {
        $sql = 'SELECT id FROM purchase_orders WHERE organization_id = ? AND order_number = ?';
        $params = [$tenant['organization_id'], $number];

        if ($exceptId !== null) {
            $sql .= ' AND id <> ?';
            $params[] = $exceptId;
        }

        if ($this->db->query($sql . ' LIMIT 1', $params)->getRowArray()) {
            throw DomainException::conflict('Nomor Purchase Order sudah digunakan.');
        }
    }

    /**
     * ASUMSI: tabel suppliers punya kolom organization_id.
     * Jika supplier adalah katalog global, hapus filter organization_id.
     */
    private function assertSupplierExists(int $supplierId, array $tenant): void
    {
        $supplier = $this->supplierModel
            ->where('organization_id', $tenant['organization_id'])
            ->find($supplierId);

        if (!$supplier) {
            throw DomainException::notFound('Supplier tidak ditemukan.');
        }
    }

    /* ------------------------------------------------------------------
     | Perhitungan item & total
     * ----------------------------------------------------------------- */

    /**
     * @param array $data hasil validatePurchaseOrder()
     * @return array{lines:array, subtotal:string, discount_amount:string, tax_amount:string, total_amount:string}
     */
    private function buildLines(array $data, array $tenant): array
    {
        $productIds = array_values(array_unique(array_column($data['items'], 'product_id')));

        // ASUMSI: products punya organization_id & model mengembalikan array.
        $products = $this->productModel
            ->where('organization_id', $tenant['organization_id'])
            ->whereIn('id', $productIds)
            ->findAll();

        $foundIds = array_map('intval', array_column($products, 'id'));

        foreach ($productIds as $productId) {
            if (!in_array($productId, $foundIds, true)) {
                throw DomainException::notFound('Produk ID ' . $productId . ' tidak ditemukan.');
            }
        }

        $lines = [];
        $subtotal = '0.00';

        foreach ($data['items'] as $index => $item) {
            $n = $index + 1;

            // Validasi satuan pembelian produk.
            $unit = $this->productUnitService->resolveUnit(
                $item['product_id'],
                $item['unit_id'],
                'purchase'
            );

            $gross = $this->bcRound(
                bcmul($item['quantity'], $item['unit_cost'], 8),
                self::MONEY_SCALE
            );

            if (bccomp($item['discount_amount'], $gross, self::MONEY_SCALE) > 0) {
                throw DomainException::validation("Item {$n}: diskon melebihi nilai item.");
            }

            $lineSubtotal = bcsub($gross, $item['discount_amount'], self::MONEY_SCALE);
            $subtotal = bcadd($subtotal, $lineSubtotal, self::MONEY_SCALE);

            $lines[] = [
                'product_id'        => $item['product_id'],
                'unit_id'           => $item['unit_id'],
                'conversion_factor' => $unit['conversion_factor'],
                'quantity'          => $item['quantity'],
                'unit_cost'         => $item['unit_cost'],
                'discount_amount'   => $item['discount_amount'],
                'subtotal'          => $lineSubtotal,
                'notes'             => $item['notes'],
            ];
        }

        if (bccomp($data['discount_amount'], $subtotal, self::MONEY_SCALE) > 0) {
            throw DomainException::validation('Diskon melebihi subtotal Purchase Order.');
        }

        $total = bcadd(
            bcsub($subtotal, $data['discount_amount'], self::MONEY_SCALE),
            $data['tax_amount'],
            self::MONEY_SCALE
        );

        return [
            'lines'           => $lines,
            'subtotal'        => $subtotal,
            'discount_amount' => $data['discount_amount'],
            'tax_amount'      => $data['tax_amount'],
            'total_amount'    => $total,
        ];
    }

    private function insertLines(int $orderId, array $lines): void
    {
        $rows = array_map(
            static fn (array $line): array => $line + ['purchase_order_id' => $orderId],
            $lines
        );

        if ($this->purchaseOrderItemModel->insertBatch($rows) === false) {
            throw new RuntimeException('Gagal menyimpan detail Purchase Order.');
        }
    }

    /* ------------------------------------------------------------------
     | Validasi & normalisasi payload
     * ----------------------------------------------------------------- */

    /**
     * Memvalidasi sekaligus menormalkan payload.
     * Angka dikembalikan sebagai string desimal (aman untuk bcmath).
     */
    private function validatePurchaseOrder(array $data): array
    {
        $orderNumber = $this->requiredString($data, 'order_number', 50); // sesuaikan panjang kolom
        $orderDate = $this->requiredString($data, 'order_date', 10);

        if (!$this->isValidDate($orderDate)) {
            throw DomainException::validation('Tanggal order tidak valid.');
        }

        $supplierId = filter_var($data['supplier_id'] ?? null, FILTER_VALIDATE_INT, [
            'options' => ['min_range' => 1],
        ]);

        if ($supplierId === false) {
            throw DomainException::validation('Supplier tidak valid.');
        }

        $purchaseMode = $data['purchase_mode'] ?? null;
        if ($purchaseMode !== null && !in_array($purchaseMode, ['delivery', 'pickup'], true)) {
            throw DomainException::validation('Metode pembelian tidak valid.');
        }

        $expectedDate = $data['expected_date'] ?? null;
        if ($expectedDate === '') {
            $expectedDate = null;
        }
        if ($expectedDate !== null) {
            if (!$this->isValidDate($expectedDate)) {
                throw DomainException::validation('Tanggal estimasi tidak valid.');
            }
            if ($expectedDate < $orderDate) {
                throw DomainException::validation('Tanggal estimasi tidak boleh sebelum tanggal order.');
            }
        }

        $rawItems = $data['items'] ?? null;
        if (!is_array($rawItems) || $rawItems === []) {
            throw DomainException::validation('Purchase Order harus memiliki minimal satu item.');
        }
        if (count($rawItems) > self::MAX_ITEMS) {
            throw DomainException::validation('Jumlah item maksimal ' . self::MAX_ITEMS . '.');
        }

        $items = [];
        $seen = [];

        foreach (array_values($rawItems) as $index => $item) {
            $n = $index + 1;

            if (!is_array($item)) {
                throw DomainException::validation("Item {$n}: format tidak valid.");
            }

            $productId = filter_var($item['product_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
            $unitId = filter_var($item['unit_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);

            if ($productId === false || $unitId === false) {
                throw DomainException::validation("Item {$n}: product_id atau unit_id tidak valid.");
            }

            $key = $productId . ':' . $unitId;
            if (isset($seen[$key])) {
                throw DomainException::validation("Item {$n}: produk dan satuan yang sama sudah ada di item lain.");
            }
            $seen[$key] = true;

            $quantity = $this->decimal($item['quantity'] ?? null, self::QTY_SCALE, "Item {$n}: quantity");
            if (bccomp($quantity, '0', self::QTY_SCALE) <= 0) {
                throw DomainException::validation("Item {$n}: quantity harus lebih dari 0.");
            }

            $items[] = [
                'product_id'      => $productId,
                'unit_id'         => $unitId,
                'quantity'        => $quantity,
                'unit_cost'       => $this->decimal($item['unit_cost'] ?? null, self::COST_SCALE, "Item {$n}: unit_cost"),
                'discount_amount' => $this->decimal($item['discount_amount'] ?? 0, self::MONEY_SCALE, "Item {$n}: diskon"),
                'notes'           => isset($item['notes']) && is_string($item['notes']) ? $item['notes'] : null,
            ];
        }

        return [
            'order_number'    => $orderNumber,
            'order_date'      => $orderDate,
            'expected_date'   => $expectedDate,
            'supplier_id'     => $supplierId,
            'purchase_mode'   => $purchaseMode,
            'discount_amount' => $this->decimal($data['discount_amount'] ?? 0, self::MONEY_SCALE, 'Diskon'),
            'tax_amount'      => $this->decimal($data['tax_amount'] ?? 0, self::MONEY_SCALE, 'Pajak'),
            'notes'           => isset($data['notes']) && is_string($data['notes']) ? $data['notes'] : null,
            'items'           => $items,
        ];
    }

    private function requiredString(array $data, string $field, int $maxLength): string
    {
        $value = $data[$field] ?? null;

        if (!is_string($value) || trim($value) === '') {
            throw DomainException::validation("Field {$field} wajib diisi.");
        }

        $value = trim($value);

        if (mb_strlen($value) > $maxLength) {
            throw DomainException::validation("Field {$field} maksimal {$maxLength} karakter.");
        }

        return $value;
    }

    /**
     * Angka >= 0, tanpa notasi ilmiah/INF, maksimal $scale desimal.
     * Mengembalikan string desimal ber-skala tetap.
     */
    private function decimal(mixed $value, int $scale, string $label): string
    {
        if (is_int($value) || is_float($value)) {
            if (is_float($value) && !is_finite($value)) {
                throw DomainException::validation("{$label} tidak valid.");
            }
            $value = number_format((float) $value, $scale, '.', '');
        }

        if (
            !is_string($value)
            || !preg_match('/^\d{1,12}(\.\d{1,' . $scale . '})?$/', trim($value))
        ) {
            throw DomainException::validation(
                "{$label} tidak valid (angka >= 0, maksimal {$scale} desimal)."
            );
        }

        return bcadd(trim($value), '0', $scale);
    }

    /** Pembulatan half-up untuk string bcmath. */
    private function bcRound(string $number, int $scale): string
    {
        $half = '0.' . str_repeat('0', $scale) . '5';

        return bccomp($number, '0', $scale + 1) >= 0
            ? bcadd($number, $half, $scale)
            : bcsub($number, $half, $scale);
    }

    private function isValidDate(mixed $date): bool
    {
        if (!is_string($date)) {
            return false;
        }

        $parsed = DateTime::createFromFormat('!Y-m-d', $date);

        return $parsed !== false && $parsed->format('Y-m-d') === $date;
    }
}
