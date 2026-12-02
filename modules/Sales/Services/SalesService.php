<?php

declare(strict_types=1);

namespace Modules\Sales\Services;

use Config\Database;
use DateTimeImmutable;
use InvalidArgumentException;
use Modules\Core\Config\DatabaseConnect;
use Modules\Master\Services\ProductPriceResolver;
use RuntimeException;
use Throwable;
use CodeIgniter\Database\BaseConnection;
use CodeIgniter\Database\Exceptions\DatabaseException;

class SalesService
{
    private const PAYMENT_METHODS = [
        'cash',
        'transfer',
        'qris',
        'debit',
        'credit',
        'other',
    ];

    private const SETTLEMENT_MODES = [
        'paid',
        'partial',
        'receivable',
    ];

    private const SALE_STATUSES = [
        'draft',
        'held',
        'posted',
        'cancelled',
    ];

    private const MAX_DUE_DATE_HORIZON_DAYS = 365;
    private const MAX_PAYMENT_ROUNDING_TOLERANCE = 0.05;
    private const MAX_NUMBER_ATTEMPTS = 5;
    private const EPSILON = 0.000001;

    /**
     * Kebijakan harga server:
     * - off     : percaya unit_price dari klien (perilaku lama).
     * - warn    : bandingkan dengan harga server, catat selisih di log,
     *             tetap pakai harga klien. Untuk masa uji.
     * - enforce : harga ditentukan server; unit_price klien yang berbeda
     *             ditolak (harga basi), dan produk tanpa harga ditolak.
     */
    private const PRICE_MODE = 'warn';
    private const PRICE_TOLERANCE = 0.005;

    private BaseConnection $db;
    private SaleNumberService $saleNumberService;
    private ProductPriceResolver $priceResolver;
    private bool $transactionStarted = false;

    public function __construct()
    {
        $dbGroup = config(DatabaseConnect::class);

        $this->db = Database::connect($dbGroup->con);
        $this->saleNumberService = new SaleNumberService($this->db);
        $this->priceResolver = new ProductPriceResolver();
    }

    // =========================================================
    // NUMBER RESERVATION
    // =========================================================

    public function reserveSaleNumber(
        string $reservationKey,
        int $userId,
        ?string $manualNumber = null
    ): array {
        $this->assertPositiveId($userId, 'Pengguna');

        $reservationKey = trim($reservationKey);

        if ($reservationKey === '' || strlen($reservationKey) > 128) {
            throw new InvalidArgumentException(
                'Kunci reservasi nomor transaksi tidak valid.'
            );
        }

        $context = service('organizationContext')
            ->getCurrentContext($userId);

        if (!is_array($context)) {
            throw new InvalidArgumentException(
                'Konteks Workspace aktif belum tersedia.'
            );
        }

        $locationCode = $context['unit']['code']
            ?? $context['organization']['code']
            ?? null;

        if (!is_string($locationCode) || trim($locationCode) === '') {
            throw new InvalidArgumentException(
                'Kode unit atau organisasi tidak ditemukan.'
            );
        }

        return $this->saleNumberService->reserve(
            $reservationKey,
            $userId,
            $manualNumber,
            strtoupper(trim($locationCode))
        );
    }

    public function previewSaleNumber(): string
    {
        return $this->generateSaleNumber();
    }

    // =========================================================
    // PUBLIC MUTATIONS
    // =========================================================

    public function createDraft(array $data, int $userId): int
    {
        $this->assertPositiveId($userId, 'Pengguna');

        return $this->transactional(
            fn (): int => $this->createDraftInternal($data, $userId)
        );
    }

    public function postSale(
        int $saleId,
        array $payment,
        int $userId
    ): bool {
        $this->assertPositiveId($saleId, 'Transaksi');
        $this->assertPositiveId($userId, 'Pengguna');

        return $this->transactional(function () use (
            $saleId,
            $payment,
            $userId
        ): bool {
            $this->postSaleInternal($saleId, $payment, $userId);

            return true;
        });
    }

    public function checkout(
        array $data,
        array $payment,
        int $userId,
        ?string $idempotencyKey = null
    ): int {
        $this->assertPositiveId($userId, 'Pengguna');

        $idempotencyKey = trim((string) $idempotencyKey);

        if ($idempotencyKey === '') {
            throw new InvalidArgumentException(
                'Idempotency-Key wajib dikirim.'
            );
        }

        if (strlen($idempotencyKey) > 128) {
            throw new InvalidArgumentException(
                'Idempotency-Key maksimal 128 karakter.'
            );
        }

        if (($payment['settlement_mode'] ?? '') === 'paid') {
            $payment = $this->normalizePaidRounding($data, $payment);
        }

        $payloadHash = $this->createCheckoutPayloadHash(
            $data,
            $payment
        );

        return $this->transactional(function () use (
            $data,
            $payment,
            $userId,
            $idempotencyKey,
            $payloadHash
        ): int {
            $now = date('Y-m-d H:i:s');

            // Memerlukan unique index (user_id, idempotency_key).
            $this->db->query(
                'INSERT IGNORE INTO sale_sync_requests
                    (user_id, idempotency_key, payload_hash, sale_id, created_at)
                 VALUES (?, ?, ?, NULL, ?)',
                [$userId, $idempotencyKey, $payloadHash, $now]
            );

            $error = $this->db->error();

            if (($error['code'] ?? 0) !== 0) {
                throw new RuntimeException(
                    'Gagal menyimpan kunci idempotensi checkout.'
                );
            }

            $request = $this->db->query(
                'SELECT id, payload_hash, sale_id
                 FROM sale_sync_requests
                 WHERE user_id = ?
                   AND idempotency_key = ?
                 FOR UPDATE',
                [$userId, $idempotencyKey]
            )->getRowArray();

            if (!$request) {
                throw new RuntimeException(
                    'Data idempotensi checkout tidak ditemukan.'
                );
            }

            if (!hash_equals(
                (string) $request['payload_hash'],
                $payloadHash
            )) {
                throw new \DomainException(
                    'Idempotency-Key sudah digunakan untuk payload berbeda.'
                );
            }

            if ($request['sale_id'] !== null) {
                return (int) $request['sale_id'];
            }

            $saleId = $this->createDraftInternal($data, $userId);

            $this->postSaleInternal($saleId, $payment, $userId);

            $updated = $this->db->table('sale_sync_requests')
                ->where('id', (int) $request['id'])
                ->where('sale_id', null)
                ->update([
                    'sale_id'    => $saleId,
                    'updated_at' => date('Y-m-d H:i:s'),
                ]);

            if (!$updated || $this->db->affectedRows() !== 1) {
                throw new RuntimeException(
                    'Gagal mengunci hasil checkout pada kunci idempotensi.'
                );
            }

            return $saleId;
        });
    }

    /**
     * Dipertahankan untuk kompatibilitas kode lama.
     * Untuk transaksi baru, gunakan checkout().
     */
    public function checkoutOld(
        array $data,
        array $payment,
        int $userId,
        ?string $idempotencyKey = null
    ): int {
        $this->assertPositiveId($userId, 'Pengguna');

        if (($payment['settlement_mode'] ?? '') === 'paid') {
            $payment = $this->normalizePaidRounding($data, $payment);
        }

        return $this->transactional(function () use (
            $data,
            $payment,
            $userId
        ): int {
            $saleId = $this->createDraftInternal($data, $userId);

            $this->postSaleInternal($saleId, $payment, $userId);

            return $saleId;
        });
    }

    // =========================================================
    // DRAFT CREATION
    // =========================================================

    private function createDraftInternal(array $data, int $userId): int
    {
        $items = $data['items'] ?? null;

        if (!is_array($items) || $items === []) {
            throw new InvalidArgumentException(
                'Item penjualan belum diisi.'
            );
        }

        $now = date('Y-m-d H:i:s');

        $customerId = $this->resolveCustomerId($data);
        $saleDate = $this->normalizeDate($data['sale_date'] ?? null);

        [$subtotal, $preparedItems] = $this->prepareItems(
            $items,
            $this->resolveCustomerPriceType($customerId)
        );

        $headerDiscount = round(
            $this->numericValue(
                $data['discount_amount'] ?? 0,
                'Diskon transaksi'
            ),
            2
        );

        $taxAmount = round(
            $this->numericValue(
                $data['tax_amount'] ?? 0,
                'Pajak'
            ),
            2
        );

        $this->assertNonNegative($headerDiscount, 'Diskon transaksi');
        $this->assertNonNegative($taxAmount, 'Pajak');

        if ($headerDiscount > $subtotal) {
            throw new InvalidArgumentException(
                'Diskon transaksi melebihi subtotal.'
            );
        }

        $charges = $this->prepareAdditionalCharges(
            $data['additional_charges'] ?? []
        );

        $chargesTotal = round(
            array_sum(array_column($charges, 'amount')),
            2
        );

        $totalAmount = round(
            $subtotal
            - $headerDiscount
            + $taxAmount
            + $chargesTotal,
            2
        );

        if (!is_finite($totalAmount) || $totalAmount <= 0) {
            throw new InvalidArgumentException(
                'Total penjualan harus lebih besar dari nol.'
            );
        }

        $reservationKey = trim(
            (string) ($data['reservation_key'] ?? '')
        );

        $saleNumber = trim(
            (string) ($data['sale_number'] ?? '')
        );

        if ($reservationKey === '' || $saleNumber === '') {
            throw new RuntimeException(
                'Reservasi dan nomor transaksi wajib tersedia.'
            );
        }

        $this->saleNumberService->assertReservation(
            $reservationKey,
            $saleNumber,
            $userId
        );

        try {
            $inserted = $this->db->table('sales')->insert([
                'sale_number'      => $saleNumber,
                'customer_id'      => $customerId,
                'sale_date'        => $saleDate,
                'status'           => 'draft',
                'subtotal'         => $subtotal,
                'discount_amount'  => $headerDiscount,
                'tax_amount'       => $taxAmount,
                'total_amount'     => $totalAmount,
                'paid_amount'      => 0,
                'amount_received'  => 0,
                'change_amount'    => 0,
                'settlement_mode'  => 'paid',
                'payment_status'   => 'unpaid',
                'payment_method'   => null,
                'reference_number' => null,
                'due_date'         => null,
                'notes'            => $this->nullableString(
                    $data['notes'] ?? null
                ),
                'created_by'       => $userId,
                'updated_by'       => null,
                'created_at'       => $now,
                'updated_at'       => $now,
            ]);

            if (!$inserted) {
                throw new RuntimeException(
                    'Gagal membuat transaksi penjualan.'
                );
            }
        } catch (DatabaseException $e) {
            if (str_contains(strtolower($e->getMessage()), 'duplicate')) {
                throw new RuntimeException(
                    'Nomor penjualan sudah digunakan. Silakan reservasi ulang.',
                    0,
                    $e
                );
            }

            throw $e;
        }

        $saleId = (int) $this->db->insertID();

        if ($saleId < 1) {
            throw new RuntimeException(
                'ID transaksi penjualan tidak berhasil dibuat.'
            );
        }

        $this->saleNumberService->consume(
            $reservationKey,
            $saleId
        );

        $this->insertAdditionalCharges(
            $saleId,
            $charges,
            $now
        );

        $this->insertSaleItems(
            $saleId,
            $preparedItems,
            $now
        );

        return $saleId;
    }

    // =========================================================
    // ADDITIONAL CHARGES
    // =========================================================

    private function prepareAdditionalCharges(mixed $charges): array
    {
        if (!is_array($charges)) {
            throw new InvalidArgumentException(
                'Format biaya tambahan tidak valid.'
            );
        }

        $allowedTypes = [
            'donation',
            'shipping',
            'packaging',
            'service',
            'other',
        ];

        $prepared = [];

        foreach ($charges as $charge) {
            if (!is_array($charge)) {
                throw new InvalidArgumentException(
                    'Data biaya tambahan tidak valid.'
                );
            }

            $type = trim((string) ($charge['type'] ?? ''));
            $label = $this->nullableString($charge['label'] ?? null);
            $description = $this->nullableString(
                $charge['description'] ?? null
            );

            $amount = round(
                $this->numericValue(
                    $charge['amount'] ?? null,
                    'Nominal biaya tambahan'
                ),
                2
            );

            if (!in_array($type, $allowedTypes, true)) {
                throw new InvalidArgumentException(
                    'Jenis biaya tambahan tidak valid.'
                );
            }

            if ($label === null || mb_strlen($label) > 100) {
                throw new InvalidArgumentException(
                    'Label biaya tambahan wajib diisi dan maksimal 100 karakter.'
                );
            }

            if ($description !== null && mb_strlen($description) > 255) {
                throw new InvalidArgumentException(
                    'Deskripsi biaya tambahan maksimal 255 karakter.'
                );
            }

            if ($amount <= 0) {
                throw new InvalidArgumentException(
                    'Nominal biaya tambahan harus lebih besar dari nol.'
                );
            }

            $prepared[] = [
                'type'        => $type,
                'label'       => $label,
                'description' => $description,
                'amount'      => $amount,
            ];
        }

        return $prepared;
    }

    private function insertAdditionalCharges(
        int $saleId,
        array $charges,
        string $now
    ): void {
        if ($charges === []) {
            return;
        }

        $rows = [];

        foreach ($charges as $charge) {
            $rows[] = [
                'sale_id'     => $saleId,
                'type'        => $charge['type'],
                'label'       => $charge['label'],
                'description' => $charge['description'],
                'amount'      => $charge['amount'],
                'created_at'  => $now,
                'updated_at'  => $now,
            ];
        }

        $inserted = $this->db
            ->table('sale_additional_charges')
            ->insertBatch($rows);

        if ($inserted === false || (int) $inserted !== count($rows)) {
            throw new RuntimeException(
                'Gagal menyimpan biaya tambahan transaksi.'
            );
        }
    }

    // =========================================================
    // POST SALE
    // =========================================================

    private function postSaleInternal(
        int $saleId,
        array $payment,
        int $userId
    ): bool {
        $sale = $this->lockSaleHeader($saleId);

        if (($sale['status'] ?? null) !== 'draft') {
            throw new RuntimeException(
                'Hanya transaksi draft yang dapat diposting.'
            );
        }

        $items = $this->lockSaleItems($saleId);

        if ($items === []) {
            throw new RuntimeException(
                'Transaksi tidak memiliki item.'
            );
        }

        $totalAmount = round(
            $this->numericValue(
                $sale['total_amount'] ?? null,
                'Total transaksi'
            ),
            2
        );

        if ($totalAmount <= 0) {
            throw new InvalidArgumentException(
                'Total transaksi harus lebih besar dari nol.'
            );
        }

        $paidAmount = $this->resolvePaidAmount(
            $payment,
            $totalAmount
        );

        $paymentMethod = $this->resolvePaymentMethod(
            $payment,
            $paidAmount
        );

        $requestedMode = $this->resolveRequestedSettlementMode(
            $payment
        );

        if ($requestedMode !== 'paid') {
            $sale = $this->ensureCreditCustomer(
                $sale,
                $payment,
                $userId
            );
        }

        $settlement = $this->resolveSettlement(
            $sale,
            $totalAmount,
            $paidAmount,
            $paymentMethod,
            $payment,
            $requestedMode
        );

        foreach ($items as $item) {
            $this->allocateStock($sale, $item, $userId);
        }

        if ($paidAmount > 0) {
            $this->recordPayment(
                $sale,
                $paidAmount,
                $paymentMethod,
                $this->nullableString(
                    $payment['reference_number'] ?? null
                ),
                $userId
            );
        }

        $now = date('Y-m-d H:i:s');

        $updated = $this->db->table('sales')
            ->where('id', $saleId)
            ->where('status', 'draft')
            ->update([
                'status'           => 'posted',
                'paid_amount'      => $paidAmount,
                'amount_received'  => $settlement['amount_received'],
                'change_amount'    => $settlement['change_amount'],
                'payment_status'   => $this->resolvePaymentStatus(
                    $totalAmount,
                    $paidAmount
                ),
                'settlement_mode'  => $settlement['settlement_mode'],
                'payment_method'   => $paymentMethod,
                'reference_number' => $this->nullableString(
                    $payment['reference_number'] ?? null
                ),
                'due_date'         => $settlement['due_date'],
                'customer_id'      => !empty($sale['customer_id'])
                    ? (int) $sale['customer_id']
                    : null,
                'collateral_note'  => $sale['collateral_note'] ?? null,
                'updated_by'       => $userId,
                'updated_at'       => $now,
            ]);

        if (!$updated || $this->db->affectedRows() !== 1) {
            throw new RuntimeException(
                'Status transaksi gagal diperbarui.'
            );
        }

        return true;
    }

    private function lockSaleHeader(int $saleId): array
    {
        $sale = $this->db->query(
            'SELECT * FROM sales WHERE id = ? FOR UPDATE',
            [$saleId]
        )->getRowArray();

        if (!$sale) {
            throw new RuntimeException(
                'Transaksi penjualan tidak ditemukan.'
            );
        }

        return $sale;
    }

    private function lockSaleItems(int $saleId): array
    {
        return $this->db->query(
            'SELECT *
             FROM sale_items
             WHERE sale_id = ?
             ORDER BY id ASC
             FOR UPDATE',
            [$saleId]
        )->getResultArray();
    }

    // =========================================================
    // HOLD / RESUME / CANCEL
    // =========================================================

    public function holdSale(int $saleId, int $userId): bool
    {
        return $this->changeDraftState(
            $saleId,
            $userId,
            'draft',
            'held',
            'Transaksi tidak dapat ditahan.'
        );
    }

    public function resumeSale(int $saleId, int $userId): bool
    {
        return $this->changeDraftState(
            $saleId,
            $userId,
            'held',
            'draft',
            'Transaksi tidak dapat dilanjutkan.'
        );
    }

    private function changeDraftState(
        int $saleId,
        int $userId,
        string $currentStatus,
        string $targetStatus,
        string $errorMessage
    ): bool {
        $this->assertPositiveId($saleId, 'Transaksi');
        $this->assertPositiveId($userId, 'Pengguna');

        return $this->transactional(function () use (
            $saleId,
            $userId,
            $currentStatus,
            $targetStatus,
            $errorMessage
        ): bool {
            $sale = $this->db->query(
                'SELECT id, status
                 FROM sales
                 WHERE id = ?
                 FOR UPDATE',
                [$saleId]
            )->getRowArray();

            if (!$sale) {
                throw new RuntimeException(
                    'Transaksi penjualan tidak ditemukan.'
                );
            }

            if ($sale['status'] !== $currentStatus) {
                throw new RuntimeException($errorMessage);
            }

            $updated = $this->db->table('sales')
                ->where('id', $saleId)
                ->where('status', $currentStatus)
                ->update([
                    'status'     => $targetStatus,
                    'updated_by' => $userId,
                    'updated_at' => date('Y-m-d H:i:s'),
                ]);

            if (!$updated || $this->db->affectedRows() !== 1) {
                throw new RuntimeException(
                    'Status transaksi gagal diperbarui.'
                );
            }

            return true;
        });
    }

    public function cancelSale(
        int $saleId,
        int $userId,
        bool $restoreHeld = false
    ): bool {
        $this->assertPositiveId($saleId, 'Transaksi');
        $this->assertPositiveId($userId, 'Pengguna');

        return $this->transactional(function () use (
            $saleId,
            $userId,
            $restoreHeld
        ): bool {
            $sale = $this->db->query(
                'SELECT id, status
                 FROM sales
                 WHERE id = ?
                 FOR UPDATE',
                [$saleId]
            )->getRowArray();

            if (!$sale) {
                throw new RuntimeException(
                    'Transaksi penjualan tidak ditemukan.'
                );
            }

            if (!in_array($sale['status'], ['draft', 'held'], true)) {
                throw new RuntimeException(
                    'Hanya transaksi draft atau held yang dapat dibatalkan.'
                );
            }

            $targetStatus = (
                $restoreHeld && $sale['status'] === 'draft'
            ) ? 'held' : 'cancelled';

            $updated = $this->db->table('sales')
                ->where('id', $saleId)
                ->whereIn('status', ['draft', 'held'])
                ->update([
                    'status'     => $targetStatus,
                    'updated_by' => $userId,
                    'updated_at' => date('Y-m-d H:i:s'),
                ]);

            if (!$updated || $this->db->affectedRows() !== 1) {
                throw new RuntimeException(
                    'Transaksi gagal dibatalkan.'
                );
            }

            return true;
        });
    }

    // =========================================================
    // SALES QUERIES
    // =========================================================

    public function getSales(array $filters = []): array
    {
        $page = $this->positiveInteger(
            $filters['page'] ?? 1,
            'Halaman',
            1
        );

        $perPage = min(
            100,
            $this->positiveInteger(
                $filters['per_page'] ?? 10,
                'Jumlah data per halaman',
                10
            )
        );

        $offset = ($page - 1) * $perPage;

        $builder = $this->db->table('sales s')
            ->select('s.*, c.name AS customer_name')
            ->join('customers c', 'c.id = s.customer_id', 'left');

        $search = trim((string) ($filters['search'] ?? ''));

        if ($search !== '') {
            $builder->groupStart()
                ->like('s.sale_number', $search)
                ->orLike('c.name', $search)
                ->groupEnd();
        }

        $status = trim((string) ($filters['status'] ?? ''));

        if ($status !== '') {
            if (!in_array($status, self::SALE_STATUSES, true)) {
                throw new InvalidArgumentException(
                    'Filter status penjualan tidak valid.'
                );
            }

            $builder->where('s.status', $status);
        }

        $total = (clone $builder)->countAllResults();

        $data = $builder
            ->orderBy('s.id', 'DESC')
            ->limit($perPage, $offset)
            ->get()
            ->getResultArray();

        return [
            'data' => $data,
            'pagination' => [
                'current_page' => $page,
                'per_page'     => $perPage,
                'total'        => $total,
                'last_page'    => max(
                    1,
                    (int) ceil($total / $perPage)
                ),
            ],
        ];
    }

    public function getSaleDetail(int $saleId): ?array
    {
        if ($saleId < 1) {
            return null;
        }

        $sale = $this->db->table('sales s')
            ->select('s.*, c.name AS customer_name')
            ->join('customers c', 'c.id = s.customer_id', 'left')
            ->where('s.id', $saleId)
            ->get()
            ->getRowArray();

        if (!$sale) {
            return null;
        }

        $sale['items'] = $this->db->table('sale_items si')
            ->select('
                si.*,
                p.name AS product_name,
                p.sku,
                p.barcode,
                pb.batch_number,
                pb.expired_at,
                u.name AS unit_name,
                u.abbreviation AS unit_abbreviation
            ')
            ->join('products p', 'p.id = si.product_id')
            ->join('product_batches pb', 'pb.id = si.batch_id', 'left')
            ->join('units u', 'u.id = si.unit_id')
            ->where('si.sale_id', $saleId)
            ->orderBy('si.id', 'ASC')
            ->get()
            ->getResultArray();

        $sale['additional_charges'] = $this->db
            ->table('sale_additional_charges')
            ->where('sale_id', $saleId)
            ->orderBy('id', 'ASC')
            ->get()
            ->getResultArray();

        $sale['additional_charges_total'] = round(
            array_sum(
                array_map(
                    static fn (array $charge): float =>
                        (float) $charge['amount'],
                    $sale['additional_charges']
                )
            ),
            2
        );

        return $sale;
    }

    // =========================================================
    // ITEM PREPARATION
    // =========================================================

    private function prepareItems(
        array $items,
        ?string $customerType = null
    ): array {
        if ($items === []) {
            throw new InvalidArgumentException(
                'Item penjualan belum diisi.'
            );
        }

        $subtotal = 0.00;
        $prepared = [];

        foreach ($items as $item) {
            if (!is_array($item)) {
                throw new InvalidArgumentException(
                    'Format item penjualan tidak valid.'
                );
            }

            $productId = $this->positiveInteger(
                $item['product_id'] ?? null,
                'Produk'
            );

            $unitId = $this->positiveInteger(
                $item['unit_id'] ?? null,
                'Satuan'
            );

            $quantity = round(
                $this->numericValue(
                    $item['quantity'] ?? null,
                    'Jumlah produk'
                ),
                3
            );

            $rawPrice = $item['unit_price'] ?? null;

            $clientPrice = ($rawPrice === null || $rawPrice === '')
                ? null
                : round(
                    $this->numericValue($rawPrice, 'Harga produk'),
                    2
                );

            $discount = round(
                $this->numericValue(
                    $item['discount_amount'] ?? 0,
                    'Diskon item'
                ),
                2
            );

            if ($quantity <= 0) {
                throw new InvalidArgumentException(
                    'Jumlah produk harus lebih besar dari nol.'
                );
            }

            if (($clientPrice !== null && $clientPrice < 0) || $discount < 0) {
                throw new InvalidArgumentException(
                    'Harga atau diskon tidak valid.'
                );
            }

            $product = $this->db->table('products')
                ->select('id')
                ->where('id', $productId)
                ->where('is_active', 1)
                ->where('deleted_at', null)
                ->get()
                ->getRowArray();

            if (!$product) {
                throw new InvalidArgumentException(
                    "Produk ID {$productId} tidak ditemukan atau tidak aktif."
                );
            }

            $productUnit = $this->db->table('product_units pu')
                ->select('
                    pu.product_id,
                    pu.unit_id,
                    pu.conversion_factor,
                    u.name AS unit_name,
                    u.abbreviation AS unit_abbreviation
                ')
                ->join('units u', 'u.id = pu.unit_id')
                ->where('pu.product_id', $productId)
                ->where('pu.unit_id', $unitId)
                ->where('pu.is_active', 1)
                ->where('pu.is_sale_unit', 1)
                ->get()
                ->getRowArray();

            if (!$productUnit) {
                throw new InvalidArgumentException(
                    "Satuan penjualan tidak valid untuk produk ID {$productId}."
                );
            }

            $conversionFactor = (float) $productUnit['conversion_factor'];

            if (!is_finite($conversionFactor) || $conversionFactor <= 0) {
                throw new RuntimeException(
                    "Faktor konversi produk ID {$productId} tidak valid."
                );
            }

            $quantityBase = round(
                $quantity * $conversionFactor,
                3
            );

            if (!is_finite($quantityBase) || $quantityBase <= 0) {
                throw new InvalidArgumentException(
                    'Kuantitas dalam satuan dasar tidak valid.'
                );
            }

            $unitPrice = $this->applyPricePolicy(
                $productId,
                $unitId,
                $quantity,
                $customerType,
                $clientPrice
            );

            $gross = round($quantity * $unitPrice, 2);

            if ($discount > $gross) {
                throw new InvalidArgumentException(
                    'Diskon item melebihi nilai penjualan.'
                );
            }

            $lineSubtotal = round($gross - $discount, 2);
            $subtotal += $lineSubtotal;

            $prepared[] = [
                'product_id'        => $productId,
                'unit_id'           => $unitId,
                'conversion_factor' => $conversionFactor,
                'quantity'          => $quantity,
                // quantity_base adalah generated column di sale_items
                // (round(quantity * conversion_factor, 3)); jangan diisi manual.
                'unit_price'        => $unitPrice,
                'discount_amount'   => $discount,
                'subtotal'          => $lineSubtotal,
                'unit_cost'         => 0,
                'batch_id'          => null,
                'notes'             => $this->nullableString(
                    $item['notes'] ?? null
                ),
            ];
        }

        return [
            round($subtotal, 2),
            $prepared,
        ];
    }

    /**
     * Jenis pelanggan untuk pemilihan harga (NULL = harga umum).
     */
    private function resolveCustomerPriceType(?int $customerId): ?string
    {
        if ($customerId === null) {
            return null;
        }

        $row = $this->db->table('customers')
            ->select('customer_type')
            ->where('id', $customerId)
            ->get()
            ->getRowArray();

        $type = trim((string) ($row['customer_type'] ?? ''));

        return $type === '' ? null : $type;
    }

    /**
     * Menentukan harga satuan final sesuai PRICE_MODE.
     */
    private function applyPricePolicy(
        int $productId,
        int $unitId,
        float $quantity,
        ?string $customerType,
        ?float $clientPrice
    ): float {
        if (self::PRICE_MODE === 'off') {
            if ($clientPrice === null) {
                throw new InvalidArgumentException(
                    'Harga produk wajib diisi.'
                );
            }

            return $clientPrice;
        }

        $enforce = self::PRICE_MODE === 'enforce';

        $resolved = $this->priceResolver->resolve(
            $productId,
            $unitId,
            sprintf('%.3F', $quantity),
            $customerType
        );

        if ($resolved === null) {
            if ($enforce || $clientPrice === null) {
                throw new InvalidArgumentException(
                    "Harga belum tersedia untuk produk ID {$productId} pada satuan yang dipilih."
                );
            }

            log_message(
                'warning',
                "Harga server tidak ditemukan: produk {$productId}, satuan {$unitId}, harga klien {$clientPrice}."
            );

            return $clientPrice;
        }

        $serverPrice = round((float) $resolved['price'], 2);

        if (
            $clientPrice !== null
            && abs($clientPrice - $serverPrice) > self::PRICE_TOLERANCE
        ) {
            log_message(
                'warning',
                "Selisih harga: produk {$productId}, satuan {$unitId}, klien {$clientPrice}, server {$serverPrice}, mode " . self::PRICE_MODE . '.'
            );

            if ($enforce) {
                throw new InvalidArgumentException(
                    "Harga produk ID {$productId} sudah berubah. Muat ulang harga lalu coba lagi."
                );
            }

            return $clientPrice;
        }

        return $serverPrice;
    }

    private function insertSaleItems(
        int $saleId,
        array $preparedItems,
        string $now
    ): void {
        if ($preparedItems === []) {
            throw new RuntimeException(
                'Tidak ada item yang dapat disimpan.'
            );
        }

        $rows = [];

        foreach ($preparedItems as $item) {
            $item['sale_id'] = $saleId;
            $item['created_at'] = $now;
            $item['updated_at'] = $now;

            $rows[] = $item;
        }

        $inserted = $this->db->table('sale_items')->insertBatch($rows);

        if ($inserted === false || (int) $inserted !== count($rows)) {
            throw new RuntimeException(
                'Gagal menyimpan seluruh item transaksi penjualan.'
            );
        }
    }

    // =========================================================
    // FEFO STOCK ALLOCATION
    // =========================================================

    private function allocateStock(
        array $sale,
        array $item,
        int $userId
    ): void {
        $saleId = (int) $sale['id'];
        $productId = (int) $item['product_id'];

        $conversionFactor = (float) $item['conversion_factor'];
        $originalQuantity = round((float) $item['quantity'], 3);
        $originalQuantityBase = round(
            (float) $item['quantity_base'],
            3
        );

        if (
            !is_finite($conversionFactor)
            || $conversionFactor <= 0
            || $originalQuantity <= 0
            || $originalQuantityBase <= 0
        ) {
            throw new RuntimeException(
                'Data kuantitas atau konversi item tidak valid.'
            );
        }

        $expectedBase = round(
            $originalQuantity * $conversionFactor,
            3
        );

        if (abs($originalQuantityBase - $expectedBase) > 0.001) {
            throw new RuntimeException(
                'Kuantitas penjualan dan satuan dasar tidak konsisten.'
            );
        }

        $movementDate = (new DateTimeImmutable(
            (string) $sale['sale_date']
        ))->format('Y-m-d H:i:s');

        $today = date('Y-m-d');

        // Kunci batch selama alokasi. Stok batch disimpan dalam satuan dasar.
        $batches = $this->db->query(
            "SELECT *
             FROM product_batches
             WHERE product_id = ?
               AND status = 'available'
               AND quantity_remaining > 0
               AND (expired_at IS NULL OR expired_at >= ?)
             ORDER BY
                (expired_at IS NULL) ASC,
                expired_at ASC,
                id ASC
             FOR UPDATE",
            [$productId, $today]
        )->getResultArray();

        $remainingQuantity = $originalQuantity;

        $originalDiscount = round(
            (float) $item['discount_amount'],
            2
        );

        $originalSubtotal = round(
            (float) $item['subtotal'],
            2
        );

        $originalGross = round(
            $originalSubtotal + $originalDiscount,
            2
        );

        $expectedGross = round(
            $originalQuantity * (float) $item['unit_price'],
            2
        );

        if (abs($originalGross - $expectedGross) > 0.001) {
            throw new RuntimeException(
                'Nilai bruto item tidak konsisten.'
            );
        }

        if (
            $originalDiscount < 0
            || $originalSubtotal < 0
            || $originalDiscount > $originalGross
        ) {
            throw new RuntimeException(
                'Nilai diskon atau subtotal item tidak valid.'
            );
        }

        $remainingGross = $originalGross;
        $remainingDiscount = $originalDiscount;

        $firstAllocation = true;
        $now = date('Y-m-d H:i:s');

        foreach ($batches as $batch) {
            if ($remainingQuantity <= self::EPSILON) {
                break;
            }

            $availableBase = round(
                (float) $batch['quantity_remaining'],
                3
            );

            if ($availableBase <= 0) {
                continue;
            }

            $maxSaleQuantity = floor(
                (
                    ($availableBase / $conversionFactor)
                    + self::EPSILON
                ) * 1000
            ) / 1000;

            if ($maxSaleQuantity <= 0) {
                continue;
            }

            $allocated = round(
                min($remainingQuantity, $maxSaleQuantity),
                3
            );

            if ($allocated <= 0) {
                continue;
            }

            $allocatedBase = round(
                $allocated * $conversionFactor,
                3
            );

            if (
                $allocatedBase <= 0
                || $allocatedBase > $availableBase + self::EPSILON
            ) {
                throw new RuntimeException(
                    'Kuantitas alokasi batch tidak valid.'
                );
            }

            $isLastAllocation = (
                abs($allocated - $remainingQuantity) < self::EPSILON
            );

            if ($isLastAllocation) {
                $allocatedGross = $remainingGross;
                $allocatedDiscount = $remainingDiscount;
            } else {
                $allocatedGross = round(
                    $originalGross
                    * ($allocated / $originalQuantity),
                    2
                );

                $allocatedGross = min(
                    $allocatedGross,
                    $remainingGross
                );

                $allocatedDiscount = round(
                    $originalDiscount
                    * ($allocated / $originalQuantity),
                    2
                );

                $allocatedDiscount = min(
                    $allocatedDiscount,
                    $remainingDiscount
                );
            }

            $allocatedSubtotal = round(
                $allocatedGross - $allocatedDiscount,
                2
            );

            if (
                $allocatedGross < 0
                || $allocatedDiscount < 0
                || $allocatedSubtotal < 0
            ) {
                throw new RuntimeException(
                    'Nilai hasil alokasi penjualan tidak valid.'
                );
            }

            $unitCost = $this->numericValue(
                $batch['unit_cost'],
                'Harga pokok batch'
            );

            // Conditional update mencegah stok menjadi negatif.
            $updated = $this->db->table('product_batches')
                ->where('id', (int) $batch['id'])
                ->where('status', 'available')
                ->where('quantity_remaining >=', $allocatedBase)
                ->update([
                    'quantity_remaining' => round(
                        $availableBase - $allocatedBase,
                        3
                    ),
                    'updated_at' => $now,
                ]);

            if (!$updated || $this->db->affectedRows() !== 1) {
                throw new RuntimeException(
                    "Gagal memperbarui stok batch ID {$batch['id']}."
                );
            }

            $allocatedItem = [
                'sale_id'           => $saleId,
                'product_id'        => $productId,
                'batch_id'          => (int) $batch['id'],
                'unit_id'           => (int) $item['unit_id'],
                'conversion_factor' => $conversionFactor,
                'quantity'          => $allocated,
                // quantity_base dihitung otomatis oleh database (generated column).
                'unit_price'        => (float) $item['unit_price'],
                'discount_amount'   => $allocatedDiscount,
                'subtotal'          => $allocatedSubtotal,
                'unit_cost'         => round(
                    $unitCost * $conversionFactor,
                    6
                ),
                'notes'             => $item['notes'] ?? null,
                'updated_at'        => $now,
            ];

            if ($firstAllocation) {
                $updated = $this->db->table('sale_items')
                    ->where('id', (int) $item['id'])
                    ->where('sale_id', $saleId)
                    ->update($allocatedItem);

                if (!$updated || $this->db->affectedRows() !== 1) {
                    throw new RuntimeException(
                        'Gagal memperbarui item hasil alokasi stok.'
                    );
                }

                $firstAllocation = false;
            } else {
                $allocatedItem['created_at'] = $now;

                $inserted = $this->db->table('sale_items')
                    ->insert($allocatedItem);

                if (!$inserted) {
                    throw new RuntimeException(
                        'Gagal menyimpan item hasil pemecahan batch.'
                    );
                }
            }

            $movementInserted = $this->db
                ->table('stock_movements')
                ->insert([
                    'product_id'     => $productId,
                    'batch_id'       => (int) $batch['id'],
                    'movement_date'  => $movementDate,
                    'movement_type'  => 'out',
                    'reference_type' => 'sale',
                    'reference_id'   => $saleId,
                    'quantity_in'    => 0,
                    'quantity_out'   => $allocatedBase,
                    'unit_cost'      => $unitCost,
                    'notes'          => 'Penjualan POS ' . $sale['sale_number'],
                    'created_by'     => $userId,
                    'created_at'     => $now,
                ]);

            if (!$movementInserted) {
                throw new RuntimeException(
                    'Gagal mencatat pergerakan stok.'
                );
            }

            $remainingQuantity = round(
                $remainingQuantity - $allocated,
                3
            );

            $remainingGross = round(
                $remainingGross - $allocatedGross,
                2
            );

            $remainingDiscount = round(
                $remainingDiscount - $allocatedDiscount,
                2
            );
        }

        if ($remainingQuantity > self::EPSILON) {
            throw new RuntimeException(
                "Stok produk ID {$productId} tidak mencukupi."
            );
        }

        if (
            abs($remainingGross) > 0.001
            || abs($remainingDiscount) > 0.001
        ) {
            throw new RuntimeException(
                'Alokasi nilai penjualan tidak konsisten.'
            );
        }
    }

    // =========================================================
    // CUSTOMER / CREDIT
    // =========================================================

    private function resolveCustomerId(array $data): ?int
    {
        $rawId = $data['customer_id'] ?? null;

        if ($rawId === null || $rawId === '') {
            return null;
        }

        $customerId = $this->positiveInteger(
            $rawId,
            'Pelanggan'
        );

        $customer = $this->db->table('customers')
            ->select('id')
            ->where('id', $customerId)
            ->where('is_active', 1)
            ->get()
            ->getRowArray();

        if (!$customer) {
            throw new InvalidArgumentException(
                'Pelanggan tidak ditemukan atau tidak aktif.'
            );
        }

        return $customerId;
    }

    private function ensureCreditCustomer(
        array $sale,
        array $payment,
        int $userId
    ): array {
        if (!empty($sale['customer_id'])) {
            return $sale;
        }

        $name = $this->nullableString(
            $payment['buyer_name'] ?? null
        );

        $phone = $this->nullableString(
            $payment['buyer_phone'] ?? null
        );

        $collateral = $this->nullableString(
            $payment['collateral_note'] ?? null
        );

        if ($name === null || $collateral === null) {
            throw new InvalidArgumentException(
                'Pembeli tempo non-terdaftar wajib diisi nama dan jaminan.'
            );
        }

        $now = date('Y-m-d H:i:s');
        $code = $this->generateCustomerCode();

        $inserted = $this->db->table('customers')->insert([
            'code'          => $code,
            'name'          => $name,
            'customer_type' => 'credit_walkin',
            'phone'         => $phone,
            'is_active'     => 1,
            'created_by'    => $userId,
            'created_at'    => $now,
            'updated_at'    => $now,
        ]);

        if (!$inserted) {
            throw new RuntimeException(
                'Gagal membuat data pembeli tempo.'
            );
        }

        $sale['customer_id'] = (int) $this->db->insertID();
        $sale['collateral_note'] = $collateral;

        if ($sale['customer_id'] < 1) {
            throw new RuntimeException(
                'ID pembeli tempo gagal dibuat.'
            );
        }

        return $sale;
    }

    // =========================================================
    // SETTLEMENT
    // =========================================================

    private function resolveSettlement(
        array $sale,
        float $totalAmount,
        float $paidAmount,
        ?string $paymentMethod,
        array $payment,
        string $requestedSettlementMode
    ): array {
        $totalAmount = round($totalAmount, 2);
        $paidAmount = round($paidAmount, 2);

        if (
            !is_finite($totalAmount)
            || !is_finite($paidAmount)
            || $totalAmount <= 0
            || $paidAmount < 0
            || $paidAmount > $totalAmount
        ) {
            throw new InvalidArgumentException(
                'Nominal transaksi atau pembayaran tidak valid.'
            );
        }

        if ($paidAmount > 0) {
            if (
                $paymentMethod === null
                || !in_array($paymentMethod, self::PAYMENT_METHODS, true)
            ) {
                throw new InvalidArgumentException(
                    'Metode pembayaran wajib dipilih.'
                );
            }
        } else {
            $paymentMethod = null;
        }

        $remaining = round($totalAmount - $paidAmount, 2);

        if ($remaining <= 0) {
            $settlementMode = 'paid';
        } elseif ($paidAmount > 0) {
            $settlementMode = 'partial';
        } else {
            $settlementMode = 'receivable';
        }

        if ($settlementMode !== $requestedSettlementMode) {
            throw new InvalidArgumentException(
                'Mode pembayaran tidak sesuai dengan nominal pembayaran.'
            );
        }

        $dueDate = null;

        if ($remaining > 0) {
            if (empty($sale['customer_id'])) {
                throw new RuntimeException(
                    'Pelanggan wajib dipilih untuk transaksi tempo atau piutang.'
                );
            }

            $dueDate = $this->normalizeDueDate(
                $payment['due_date'] ?? null
            );
        }

        if (
            in_array($paymentMethod, ['transfer', 'qris'], true)
            && !filter_var(
                $payment['payment_confirmed'] ?? false,
                FILTER_VALIDATE_BOOLEAN
            )
        ) {
            throw new RuntimeException(
                'Pembayaran transfer atau QRIS harus dikonfirmasi kasir.'
            );
        }

        $amountReceived = $paidAmount;
        $changeAmount = 0.00;

        if ($paymentMethod === 'cash') {
            $received = round(
                $this->numericValue(
                    $payment['amount_received'] ?? 0,
                    'Uang diterima'
                ),
                2
            );

            if ($received < 0) {
                throw new InvalidArgumentException(
                    'Uang diterima tidak boleh negatif.'
                );
            }

            if ($received == 0.0) {
                $received = $paidAmount;
            }

            if ($received < $paidAmount) {
                throw new InvalidArgumentException(
                    'Uang diterima kurang dari jumlah pembayaran.'
                );
            }

            $amountReceived = $received;

            $changeAmount = round(
                $amountReceived - $paidAmount,
                2
            );

            if (
                $settlementMode === 'partial'
                && $changeAmount > 0
            ) {
                throw new InvalidArgumentException(
                    'Pembayaran tunai sebagian harus sesuai dengan uang yang diterima.'
                );
            }
        }

        return [
            'settlement_mode' => $settlementMode,
            'due_date'        => $dueDate,
            'amount_received' => $amountReceived,
            'change_amount'   => $changeAmount,
        ];
    }

    private function resolvePaidAmount(
        array $payment,
        float $totalAmount
    ): float {
        $paidAmount = round(
            $this->numericValue(
                $payment['amount'] ?? null,
                'Jumlah pembayaran'
            ),
            2
        );

        $appliedRaw = $payment['applied_amount']
            ?? $payment['amount']
            ?? 0;

        $appliedAmount = round(
            $this->numericValue(
                $appliedRaw,
                'Nominal pembayaran diterapkan'
            ),
            2
        );

        if (
            $paidAmount < 0
            || $paidAmount > $totalAmount
            || abs($paidAmount - $appliedAmount) > 0.001
        ) {
            throw new InvalidArgumentException(
                'Nominal pembayaran tidak valid atau tidak konsisten.'
            );
        }

        return $paidAmount;
    }

    private function resolvePaymentMethod(
        array $payment,
        float $paidAmount
    ): ?string {
        if ($paidAmount <= 0) {
            return null;
        }

        $method = trim(
            (string) ($payment['payment_method'] ?? '')
        );

        if (!in_array($method, self::PAYMENT_METHODS, true)) {
            throw new InvalidArgumentException(
                'Metode pembayaran tidak valid.'
            );
        }

        return $method;
    }

    private function resolveRequestedSettlementMode(
        array $payment
    ): string {
        $mode = trim(
            (string) ($payment['settlement_mode'] ?? '')
        );

        if (!in_array($mode, self::SETTLEMENT_MODES, true)) {
            throw new InvalidArgumentException(
                'Mode pembayaran tidak valid.'
            );
        }

        return $mode;
    }

    private function resolvePaymentStatus(
        float $totalAmount,
        float $paidAmount
    ): string {
        $remaining = round($totalAmount - $paidAmount, 2);

        if ($remaining <= 0) {
            return 'paid';
        }

        return $paidAmount > 0 ? 'partial' : 'unpaid';
    }

    // =========================================================
    // PAYMENT RECORDING
    // =========================================================

    private function recordPayment(
        array $sale,
        float $amount,
        string $method,
        ?string $referenceNumber,
        int $userId
    ): void {
        $amount = round($amount, 2);

        $this->assertPositiveId(
            (int) ($sale['id'] ?? 0),
            'Referensi penjualan'
        );

        $this->assertPositiveId($userId, 'Pengguna');

        if (!is_finite($amount) || $amount <= 0) {
            throw new InvalidArgumentException(
                'Nominal pembayaran harus lebih besar dari nol.'
            );
        }

        if (!in_array($method, self::PAYMENT_METHODS, true)) {
            throw new InvalidArgumentException(
                'Metode pembayaran tidak valid.'
            );
        }

        $now = date('Y-m-d H:i:s');

        $paymentNumber = $this->generateNumber(
            'customer_payments',
            'payment_number',
            'CP'
        );

        $transactionNumber = $this->generateNumber(
            'cash_transactions',
            'transaction_number',
            'CT'
        );

        if (!empty($sale['customer_id'])) {
            $paymentInserted = $this->db
                ->table('customer_payments')
                ->insert([
                    'payment_number'        => $paymentNumber,
                    'customer_id'           => (int) $sale['customer_id'],
                    'sale_id'               => (int) $sale['id'],
                    'distribution_order_id' => null,
                    'payment_date'          => date('Y-m-d'),
                    'amount'                => $amount,
                    'payment_method'        => $method,
                    'reference_number'      => $referenceNumber,
                    'notes'                 => 'Pembayaran POS ' . $sale['sale_number'],
                    'created_by'            => $userId,
                    'created_at'            => $now,
                ]);

            if (!$paymentInserted) {
                throw new RuntimeException(
                    'Gagal mencatat pembayaran pelanggan.'
                );
            }
        }

        $cashInserted = $this->db
            ->table('cash_transactions')
            ->insert([
                'transaction_number' => $transactionNumber,
                'transaction_date'   => $now,
                'transaction_type'   => 'in',
                'reference_type'     => 'sale',
                'reference_id'       => (int) $sale['id'],
                'description'        => 'Pembayaran POS ' . $sale['sale_number'],
                'amount'             => $amount,
                'payment_method'     => $method,
                'created_by'         => $userId,
                'created_at'         => $now,
            ]);

        if (!$cashInserted) {
            throw new RuntimeException(
                'Gagal mencatat transaksi kas masuk.'
            );
        }
    }

    // =========================================================
    // NUMBER GENERATION
    // =========================================================

    private function generateSaleNumber(): string
    {
        for ($attempt = 0; $attempt < self::MAX_NUMBER_ATTEMPTS; $attempt++) {
            $number = 'POS-' . date('Ymd-His') . '-' . random_int(100000, 999999);

            $exists = $this->db->table('sales')
                ->where('sale_number', $number)
                ->countAllResults() > 0;

            if (!$exists) {
                return $number;
            }
        }

        throw new RuntimeException(
            'Gagal membuat nomor penjualan unik.'
        );
    }

    private function generateCustomerCode(): string
    {
        for ($attempt = 0; $attempt < self::MAX_NUMBER_ATTEMPTS; $attempt++) {
            $code = 'TMP' . date('ymd') . random_int(1000, 9999);

            $exists = $this->db->table('customers')
                ->where('code', $code)
                ->countAllResults() > 0;

            if (!$exists) {
                return $code;
            }
        }

        throw new RuntimeException(
            'Gagal membuat kode pelanggan unik.'
        );
    }

    private function generateNumber(
        string $table,
        string $column,
        string $prefix
    ): string {
        $allowed = [
            'customer_payments' => 'payment_number',
            'cash_transactions' => 'transaction_number',
        ];

        if (($allowed[$table] ?? null) !== $column) {
            throw new InvalidArgumentException(
                'Target pembuatan nomor tidak diizinkan.'
            );
        }

        for ($attempt = 0; $attempt < self::MAX_NUMBER_ATTEMPTS; $attempt++) {
            $number = $prefix
                . date('YmdHis')
                . random_int(100000, 999999);

            $exists = $this->db->table($table)
                ->where($column, $number)
                ->countAllResults() > 0;

            if (!$exists) {
                return $number;
            }
        }

        throw new RuntimeException(
            "Gagal membuat nomor unik untuk {$table}.{$column}."
        );
    }

    // =========================================================
    // CHECKOUT HASH / ROUNDING
    // =========================================================

    private function createCheckoutPayloadHash(
        array $data,
        array $payment
    ): string {
        $payload = [
            'sale'    => $this->normalizeHashValue($data),
            'payment' => $this->normalizeHashValue($payment),
        ];

        $json = json_encode(
            $payload,
            JSON_UNESCAPED_UNICODE
                | JSON_UNESCAPED_SLASHES
                | JSON_PRESERVE_ZERO_FRACTION
                | JSON_THROW_ON_ERROR
        );

        return hash('sha256', $json);
    }

    private function normalizeHashValue(mixed $value): mixed
    {
        if (!is_array($value)) {
            return $value;
        }

        if (array_is_list($value)) {
            return array_map(
                fn ($item) => $this->normalizeHashValue($item),
                $value
            );
        }

        ksort($value);

        foreach ($value as $key => $item) {
            $value[$key] = $this->normalizeHashValue($item);
        }

        return $value;
    }

    private function normalizePaidRounding(
        array $data,
        array $payment
    ): array {
        $total = $this->estimateTotalFromData($data);

        $paid = round(
            $this->numericValue(
                $payment['amount'] ?? 0,
                'Jumlah pembayaran'
            ),
            2
        );

        if (
            $total > 0
            && abs($paid - $total)
                <= self::MAX_PAYMENT_ROUNDING_TOLERANCE
        ) {
            $payment['amount'] = $total;
            $payment['applied_amount'] = $total;
        }

        return $payment;
    }

    private function estimateTotalFromData(array $data): float
    {
        $items = $data['items'] ?? [];

        if (!is_array($items) || $items === []) {
            throw new InvalidArgumentException(
                'Item penjualan belum diisi.'
            );
        }

        $subtotal = 0.00;

        foreach ($items as $item) {
            if (!is_array($item)) {
                throw new InvalidArgumentException(
                    'Format item penjualan tidak valid.'
                );
            }

            $quantity = round(
                $this->numericValue(
                    $item['quantity'] ?? null,
                    'Jumlah produk'
                ),
                3
            );

            $unitPrice = round(
                $this->numericValue(
                    $item['unit_price'] ?? null,
                    'Harga produk'
                ),
                2
            );

            $discount = round(
                $this->numericValue(
                    $item['discount_amount'] ?? 0,
                    'Diskon item'
                ),
                2
            );

            if ($quantity <= 0 || $unitPrice < 0 || $discount < 0) {
                throw new InvalidArgumentException(
                    'Kuantitas, harga, atau diskon item tidak valid.'
                );
            }

            $gross = round($quantity * $unitPrice, 2);

            if ($discount > $gross) {
                throw new InvalidArgumentException(
                    'Diskon item melebihi nilai penjualan.'
                );
            }

            $subtotal += round($gross - $discount, 2);
        }

        $headerDiscount = round(
            $this->numericValue(
                $data['discount_amount'] ?? 0,
                'Diskon transaksi'
            ),
            2
        );

        $taxAmount = round(
            $this->numericValue(
                $data['tax_amount'] ?? 0,
                'Pajak'
            ),
            2
        );

        $this->assertNonNegative(
            $headerDiscount,
            'Diskon transaksi'
        );

        $this->assertNonNegative($taxAmount, 'Pajak');

        if ($headerDiscount > $subtotal) {
            throw new InvalidArgumentException(
                'Diskon transaksi melebihi subtotal.'
            );
        }

        $charges = $this->prepareAdditionalCharges(
            $data['additional_charges'] ?? []
        );

        $chargesTotal = array_sum(
            array_column($charges, 'amount')
        );

        $total = round(
            $subtotal
            - $headerDiscount
            + $taxAmount
            + $chargesTotal,
            2
        );

        if (!is_finite($total) || $total <= 0) {
            throw new InvalidArgumentException(
                'Total transaksi tidak valid.'
            );
        }

        return $total;
    }

    // =========================================================
    // DATE NORMALIZATION
    // =========================================================

    private function normalizeDate(mixed $value): string
    {
        $now = new DateTimeImmutable('now');

        if ($value === null || trim((string) $value) === '') {
            return $now->format('Y-m-d H:i:s');
        }

        try {
            $date = new DateTimeImmutable((string) $value);
        } catch (Throwable) {
            throw new InvalidArgumentException(
                'Tanggal penjualan tidak valid.'
            );
        }

        if (
            $date->format('Y-m-d') !== $now->format('Y-m-d')
            || $date > $now->modify('+5 minutes')
        ) {
            throw new InvalidArgumentException(
                'Tanggal penjualan POS harus hari ini.'
            );
        }

        return $date->format('Y-m-d H:i:s');
    }

    private function normalizeDueDate(mixed $value): string
    {
        $text = trim((string) ($value ?? ''));

        if ($text === '') {
            throw new InvalidArgumentException(
                'Tanggal jatuh tempo wajib diisi.'
            );
        }

        $date = DateTimeImmutable::createFromFormat('!Y-m-d', $text);
        $errors = DateTimeImmutable::getLastErrors();

        if (
            $date === false
            || (
                $errors !== false
                && (
                    $errors['warning_count'] > 0
                    || $errors['error_count'] > 0
                )
            )
            || $date->format('Y-m-d') !== $text
        ) {
            throw new InvalidArgumentException(
                'Format tanggal jatuh tempo tidak valid.'
            );
        }

        $today = new DateTimeImmutable('today');

        if ($date < $today) {
            throw new InvalidArgumentException(
                'Tanggal jatuh tempo tidak boleh sebelum hari ini.'
            );
        }

        $maxDate = $today->modify(
            '+' . self::MAX_DUE_DATE_HORIZON_DAYS . ' days'
        );

        if ($date > $maxDate) {
            throw new InvalidArgumentException(
                'Tanggal jatuh tempo tidak boleh lebih dari '
                . self::MAX_DUE_DATE_HORIZON_DAYS
                . ' hari.'
            );
        }

        return $date->format('Y-m-d');
    }

    // =========================================================
    // VALIDATION HELPERS
    // =========================================================

    private function assertPositiveId(
        int $id,
        string $label
    ): void {
        if ($id < 1) {
            throw new InvalidArgumentException(
                "{$label} tidak valid."
            );
        }
    }

    private function positiveInteger(
        mixed $value,
        string $label,
        int $default = 0
    ): int {
        if ($value === null || $value === '') {
            if ($default > 0) {
                return $default;
            }

            throw new InvalidArgumentException(
                "{$label} tidak valid."
            );
        }

        if (
            is_bool($value)
            || (!is_int($value) && !is_string($value))
            || !preg_match('/^[1-9][0-9]*$/', (string) $value)
        ) {
            throw new InvalidArgumentException(
                "{$label} harus berupa bilangan bulat positif."
            );
        }

        $number = (int) $value;

        if ($number < 1) {
            throw new InvalidArgumentException(
                "{$label} tidak valid."
            );
        }

        return $number;
    }

    private function numericValue(
        mixed $value,
        string $label
    ): float {
        if (
            is_bool($value)
            || $value === null
            || !is_numeric($value)
        ) {
            throw new InvalidArgumentException(
                "{$label} harus berupa angka."
            );
        }

        $number = (float) $value;

        if (!is_finite($number)) {
            throw new InvalidArgumentException(
                "{$label} tidak valid."
            );
        }

        return $number;
    }

    private function nullableString(mixed $value): ?string
    {
        if ($value === null) {
            return null;
        }

        $value = trim((string) $value);

        return $value === '' ? null : $value;
    }

    private function assertNonNegative(
        float $value,
        string $label
    ): void {
        if (!is_finite($value) || $value < 0) {
            throw new InvalidArgumentException(
                "{$label} tidak boleh negatif."
            );
        }
    }

    // =========================================================
    // TRANSACTION MANAGEMENT
    // =========================================================

    /**
     * Menjalankan callback dalam satu transaksi.
     * Semua public mutation menggunakan helper ini.
     */

    private function transactional(callable $callback): mixed
    {
        // Cegah nested transaction pada instance service yang sama.
        if ($this->transactionStarted) {
            throw new RuntimeException(
                'Transaksi database sudah aktif pada service ini.'
            );
        }

        if (!$this->db->transBegin()) {
            throw new RuntimeException(
                'Gagal memulai transaksi database.'
            );
        }

        $this->transactionStarted = true;

        try {
            $result = $callback();

            if ($this->db->transStatus() === false) {
                throw new RuntimeException(
                    'Transaksi database mengalami kegagalan.'
                );
            }

            if (!$this->db->transCommit()) {
                throw new RuntimeException(
                    'Gagal melakukan commit transaksi database.'
                );
            }

            $this->transactionStarted = false;

            return $result;
        } catch (Throwable $e) {
            $this->rollbackTransaction();

            throw $e;
        }
    }


    private function rollbackTransaction(): void
    {
        if (!$this->transactionStarted) {
            return;
        }

        try {
            $this->db->transRollback();
        } finally {
            $this->transactionStarted = false;
        }
    }
}
