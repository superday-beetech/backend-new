<?php

declare(strict_types=1);

namespace Modules\Sales\Services;

use CodeIgniter\Database\BaseConnection;
use CodeIgniter\Database\Exceptions\DatabaseException;
use Closure;
use Config\Database;
use DateTimeImmutable;
use InvalidArgumentException;
use Modules\Core\Config\DatabaseConnect;
use Modules\Master\Services\ProductPriceResolver;
use Modules\Sales\Config\SalesPolicy;
use Modules\Sales\Exceptions\BusinessRuleException;
use Modules\Sales\Exceptions\ConflictException;
use Modules\Sales\Exceptions\InsufficientStockException;
use Modules\Sales\Exceptions\SaleAccessDeniedException;
use Modules\Sales\Exceptions\SaleNotFoundException;
use Modules\Core\Services\DocumentNumberService;
use RuntimeException;
use Throwable;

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
    private const MAX_TRANSACTION_ATTEMPTS = 3;
    private const EPSILON = 0.000001;
    private const BATCH_LOCK_CHUNK = 20;
    // Batas ukuran request dan nilai. Sesuaikan dengan lebar DECIMAL kolom.
    private const MAX_ITEMS = 200;
    private const MAX_CHARGES = 20;
    private const MAX_QUANTITY = 999999.999;
    private const MAX_ABS_VALUE = 1.0E+12;

    // Field volatil dari klien yang tidak ikut hash idempotensi.
    private const HASH_IGNORED_SALE_KEYS = ['sale_date'];

    private BaseConnection $db;
    private SaleNumberService $saleNumberService;
    private ProductPriceResolver $priceResolver;
    private SalesPolicy $policy;
    private Closure $clock;
    private DocumentNumberService $documentNumbers;
    private bool $transactionStarted = false;
    private array $branchCache = [];

    public function __construct(
        ?BaseConnection $db = null,
        ?SaleNumberService $saleNumberService = null,
        ?ProductPriceResolver $priceResolver = null,
        ?SalesPolicy $policy = null,
        ?Closure $clock = null,
        ?DocumentNumberService $documentNumbers = null
    ) {
        $this->policy = $policy ?? new SalesPolicy();

        if (!in_array($this->policy->priceMode, ['off', 'warn', 'enforce'], true)) {
            throw new RuntimeException('Konfigurasi priceMode tidak valid.');
        }

        if (!in_array($this->policy->saleAccessPolicy, ['any', 'creator'], true)) {
            throw new RuntimeException('Konfigurasi saleAccessPolicy tidak valid.');
        }

        if ($db === null) {
            $dbGroup = config(DatabaseConnect::class);
            $db = Database::connect($dbGroup->con);
        }

        $this->db = $db;

        $this->clock = $clock
            ?? static fn (): DateTimeImmutable => new DateTimeImmutable('now');

        $this->saleNumberService = $saleNumberService
              ?? new SaleNumberService(
                  $db,
                  $this->policy->isolationLevel,
                  $this->policy->maxActiveReservations,
                  $this->clock
              );

        $this->priceResolver = $priceResolver ?? new ProductPriceResolver();
        $this->documentNumbers = $documentNumbers ?? new DocumentNumberService($db, $this->clock);

        if (!in_array($this->policy->readScope, ['unit', 'memberships'], true)) {
            throw new RuntimeException('Konfigurasi readScope tidak valid.');
        }

        if (!in_array($this->policy->isolationLevel, [null, 'READ COMMITTED', 'REPEATABLE READ'], true)) {
            throw new RuntimeException(
                'Konfigurasi isolationLevel tidak valid (null, READ COMMITTED, atau REPEATABLE READ).'
            );
        }

        if (!in_array($this->policy->taxMode, ['client', 'server'], true)) {
            throw new RuntimeException('Konfigurasi taxMode tidak valid.');
        }
        foreach ([
            'maxItemDiscountPercent'   => $this->policy->maxItemDiscountPercent,
            'maxHeaderDiscountPercent' => $this->policy->maxHeaderDiscountPercent,
            'taxRatePercent'           => $this->policy->taxRatePercent,
        ] as $name => $value) {
            if (!is_finite($value) || $value < 0 || $value > 100) {
                throw new RuntimeException("Konfigurasi {$name} harus antara 0 dan 100.");
            }
        }

        if ($this->policy->saleDateMaxAgeHours < 0 || $this->policy->saleDateMaxAgeHours > 168) {
            throw new RuntimeException('Konfigurasi saleDateMaxAgeHours harus antara 0 dan 168.');
        }
    }

    // =========================================================
    // CLOCK / LOGGING
    // =========================================================

    private function now(): DateTimeImmutable
    {
        return ($this->clock)();
    }

    private function nowString(): string
    {
        return $this->now()->format('Y-m-d H:i:s');
    }

    private function today(): string
    {
        return $this->now()->format('Y-m-d');
    }

    private function logEvent(
        string $event,
        array $context = [],
        string $level = 'info'
    ): void {
        $requestId = $_SERVER['HTTP_X_REQUEST_ID'] ?? null;

        if (is_string($requestId) && $requestId !== '') {
            $context['request_id'] = $requestId;
        }

        log_message(
            $level,
            $event . ' ' . json_encode(
                $context,
                JSON_UNESCAPED_UNICODE
                    | JSON_UNESCAPED_SLASHES
                    | JSON_PARTIAL_OUTPUT_ON_ERROR
            )
        );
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

        $branch = $this->resolveBranchContext($userId);

        return $this->saleNumberService->reserve(
            $reservationKey,
            $userId,
            $manualNumber,
            $branch['organization_id'],
            $branch['unit_id'],
            $branch['unit_code']
        );

    }

    /**
 * Organisasi, unit, dan kode unit aktif milik pengguna, diverifikasi ulang
 * ke database oleh OrganizationContextService. Tidak pernah dari body request.
 *
 * @return array{organization_id:int,unit_id:int,unit_code:string,visible_unit_ids:int[]}
 */
    private function resolveBranchContext(int $userId): array
    {
        if (isset($this->branchCache[$userId])) {
            return $this->branchCache[$userId];
        }

        $context = service('organizationContext')->getCurrentContext($userId);

        if (!is_array($context)) {
            throw new BusinessRuleException(
                'Pilih organisasi aktif sebelum bertransaksi.'
            );
        }

        $organizationId = (int) ($context['organization']['id'] ?? 0);
        $unitId = (int) ($context['unit']['id'] ?? 0);
        $unitCode = strtoupper(trim((string) ($context['unit']['code'] ?? '')));

        if ($organizationId < 1) {
            throw new BusinessRuleException(
                'Pilih organisasi aktif sebelum bertransaksi.'
            );
        }

        if ($unitId < 1 || $unitCode === '') {
            throw new BusinessRuleException(
                'Pilih unit atau cabang aktif sebelum bertransaksi.'
            );
        }

        $visible = [];

        foreach ($context['available_units'] ?? [] as $unit) {
            $visible[] = (int) $unit['id'];
        }

        if (!in_array($unitId, $visible, true)) {
            $visible[] = $unitId;
        }

        return $this->branchCache[$userId] = [
            'organization_id'  => $organizationId,
            'unit_id'          => $unitId,
            'unit_code'        => $unitCode,
            'visible_unit_ids' => $visible,
        ];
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

    /*     public function postSale(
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
        } */


    public function postSale(
        int $saleId,
        array $payment,
        int $userId,
        ?string $idempotencyKey = null
    ): bool {
        $this->assertPositiveId($saleId, 'Transaksi');
        $this->assertPositiveId($userId, 'Pengguna');

        if ($idempotencyKey === null || trim($idempotencyKey) === '') {
            // Jalur kompatibilitas sementara.
            // Controller sebaiknya selalu mengirim Idempotency-Key.
            return $this->transactional(function () use (
                $saleId,
                $payment,
                $userId
            ): bool {
                $this->postSaleInternal($saleId, $payment, $userId);

                return true;
            });
        }

        $result = $this->runIdempotentSaleMutation(
            'post_sale',
            $saleId,
            $payment,
            $userId,
            $idempotencyKey,
            function () use ($saleId, $payment, $userId): int {
                $this->postSaleInternal($saleId, $payment, $userId);

                return $saleId;
            }
        );

        return $result === $saleId;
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

        $branch = $this->resolveBranchContext($userId);

        // Hash dari payload mentah klien ditambah unit aktif: key yang sama dari
        // unit berbeda dianggap payload berbeda.
        $payloadHash = $this->createCheckoutPayloadHash($data, $payment, $branch);

        return $this->transactional(function () use (
            $data,
            $payment,
            $userId,
            $idempotencyKey,
            $payloadHash,
            $branch
        ): int {
            $now = $this->nowString();

            $result = $this->db->query(
                'INSERT INTO sale_sync_requests
                (user_id, idempotency_key, payload_hash, organization_id,
                organization_unit_id, sale_id, created_at, updated_at)
            VALUES (?, ?, ?, ?, ?, NULL, ?, ?)
            ON DUPLICATE KEY UPDATE id = LAST_INSERT_ID(id)',
                [
                $userId,
                $idempotencyKey,
                $payloadHash,
                $branch['organization_id'],
                $branch['unit_id'],
                $now,
                $now,
            ]
            );
            if ($result === false) {
                throw new RuntimeException(
                    'Gagal menyimpan kunci idempotensi checkout.'
                );
            }

            $request = $this->db->query(
                'SELECT id, payload_hash, sale_id
                 FROM sale_sync_requests
                 WHERE user_id = ?
                   AND idempotency_key = ?
                   AND organization_id = ?
                   AND organization_unit_id = ?
                 FOR UPDATE',
                [$userId, $idempotencyKey, $branch['organization_id'], $branch['unit_id']]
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
                throw new ConflictException(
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
                ->where('organization_id', $branch['organization_id'])
                ->where('organization_unit_id', $branch['unit_id'])
                ->where('sale_id', null)
                ->update([
                    'sale_id'    => $saleId,
                    'updated_at' => $this->nowString(),
                ]);

            if (!$updated || $this->db->affectedRows() !== 1) {
                throw new RuntimeException(
                    'Gagal mengunci hasil checkout pada kunci idempotensi.'
                );
            }

            return $saleId;
        });
    }

    private function createCheckoutPayloadHash(
        array $data,
        array $payment,
        array $branch
    ): string {
        foreach (self::HASH_IGNORED_SALE_KEYS as $key) {
            unset($data[$key]);
        }

        $payload = [
            'branch'  => [$branch['organization_id'], $branch['unit_id']],
            'sale'    => $this->normalizeHashValue($data),
            'payment' => $this->normalizeHashValue($payment),
        ];

        $json = json_encode(
            $payload,
            JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_THROW_ON_ERROR
        );

        return hash('sha256', $json);
    }


    /**
     * Menjalankan mutasi transaksi dengan idempotency key.
     *
     * Satu key hanya boleh digunakan untuk satu operasi dan satu payload.
     * Hasil mutasi disimpan pada sale_sync_requests.sale_id.
     *
     * @param callable():int $callback
     */
    private function runIdempotentSaleMutation(
        string $operation,
        int $saleId,
        array $payload,
        int $userId,
        string $idempotencyKey,
        callable $callback
    ): int {
        $idempotencyKey = trim($idempotencyKey);

        if ($idempotencyKey === '' || strlen($idempotencyKey) > 128) {
            throw new InvalidArgumentException(
                'Idempotency-Key wajib diisi dan maksimal 128 karakter.'
            );
        }

        $branch = $this->resolveBranchContext($userId);

        $hashPayload = [
            'operation' => $operation,
            'sale_id'   => $saleId,
            'branch'    => [
                $branch['organization_id'],
                $branch['unit_id'],
            ],
            'payload'   => $this->normalizeHashValue($payload),
        ];

        $payloadHash = hash(
            'sha256',
            json_encode(
                $hashPayload,
                JSON_UNESCAPED_UNICODE
                    | JSON_UNESCAPED_SLASHES
                    | JSON_THROW_ON_ERROR
            )
        );

        return $this->transactional(function () use (
            $operation,
            $saleId,
            $userId,
            $idempotencyKey,
            $payloadHash,
            $branch,
            $callback
        ): int {
            $now = $this->nowString();

            $inserted = $this->db->query(
                'INSERT INTO sale_sync_requests
                (
                    user_id,
                    idempotency_key,
                    payload_hash,
                    organization_id,
                    organization_unit_id,
                    sale_id,
                    created_at,
                    updated_at
                )
             VALUES (?, ?, ?, ?, ?, NULL, ?, ?)
             ON DUPLICATE KEY UPDATE id = LAST_INSERT_ID(id)',
                [
                    $userId,
                    $idempotencyKey,
                    $payloadHash,
                    $branch['organization_id'],
                    $branch['unit_id'],
                    $now,
                    $now,
                ]
            );

            if ($inserted === false) {
                throw new RuntimeException(
                    "Gagal membuat idempotency record {$operation}."
                );
            }

            $request = $this->db->query(
                'SELECT id, payload_hash, sale_id
             FROM sale_sync_requests
             WHERE user_id = ?
               AND idempotency_key = ?
               AND organization_id = ?
               AND organization_unit_id = ?
             FOR UPDATE',
                [$userId, $idempotencyKey, $branch['organization_id'], $branch['unit_id']]
            )->getRowArray();

            if (!$request) {
                throw new RuntimeException(
                    'Idempotency record tidak ditemukan.'
                );
            }

            if (!hash_equals(
                (string) $request['payload_hash'],
                $payloadHash
            )) {
                throw new ConflictException(
                    'Idempotency-Key sudah digunakan untuk operasi atau payload berbeda.'
                );
            }

            // Request sebelumnya sudah berhasil.
            if ($request['sale_id'] !== null) {
                $storedSaleId = (int) $request['sale_id'];

                if ($storedSaleId !== $saleId) {
                    throw new ConflictException(
                        'Idempotency-Key terikat pada transaksi lain.'
                    );
                }

                return $storedSaleId;
            }

            // Seluruh mutasi harus terjadi dalam transaksi yang sama.
            $resultSaleId = (int) $callback();

            if ($resultSaleId !== $saleId) {
                throw new RuntimeException(
                    'Hasil mutasi tidak sesuai dengan transaksi yang diminta.'
                );
            }

            $updated = $this->db->table('sale_sync_requests')
                ->where('id', (int) $request['id'])
                ->where('organization_id', $branch['organization_id'])
                ->where('organization_unit_id', $branch['unit_id'])
                ->where('sale_id', null)
                ->update([
                    'sale_id'    => $resultSaleId,
                    'updated_at' => $this->nowString(),
                ]);

            if (!$updated || $this->db->affectedRows() !== 1) {
                throw new RuntimeException(
                    'Gagal menyimpan hasil idempotency.'
                );
            }

            return $resultSaleId;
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

        if (count($items) > self::MAX_ITEMS) {
            throw new InvalidArgumentException(
                'Jumlah item melebihi batas ' . self::MAX_ITEMS . '.'
            );
        }

        $branch = $this->resolveBranchContext($userId);

        $now = $this->nowString();

        $customerId = $this->resolveCustomerId($data, $branch['organization_id']);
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

        /* $taxAmount = round(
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
        } */

        $this->assertNonNegative($headerDiscount, 'Diskon transaksi');

        if ($headerDiscount > $subtotal) {
            throw new InvalidArgumentException(
                'Diskon transaksi melebihi subtotal.'
            );
        }

        $this->assertDiscountWithinPolicy(
            $headerDiscount,
            $subtotal,
            $this->policy->maxHeaderDiscountPercent,
            'Diskon transaksi'
        );

        $taxAmount = $this->resolveTaxAmount($data, $subtotal, $headerDiscount);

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
            throw new BusinessRuleException(
                'Reservasi dan nomor transaksi wajib tersedia.'
            );
        }

        $this->saleNumberService->assertReservation(
            $reservationKey,
            $saleNumber,
            $userId,
            $branch['organization_id'],
            $branch['unit_id']
        );

        try {
            $inserted = $this->db->table('sales')->insert([
                'sale_number'      => $saleNumber,
                'organization_id'      => $branch['organization_id'],
                'organization_unit_id' => $branch['unit_id'],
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
            if (
                (int) $e->getCode() === 1062
                || str_contains(strtolower($e->getMessage()), 'duplicate')
            ) {
                throw new ConflictException(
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
            $saleId,
            $branch['organization_id'],
            $branch['unit_id']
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


    public function updateDraft(
        int $saleId,
        array $data,
        int $userId,
        ?string $idempotencyKey = null
    ): int {
        $this->assertPositiveId($saleId, 'Transaksi');
        $this->assertPositiveId($userId, 'Pengguna');

        if ($idempotencyKey !== null && trim($idempotencyKey) !== '') {
            return $this->runIdempotentSaleMutation(
                'update_draft',
                $saleId,
                $data,
                $userId,
                $idempotencyKey,
                function () use ($saleId, $data, $userId): int {
                    return $this->updateDraftInternal(
                        $saleId,
                        $data,
                        $userId
                    );
                }
            );
        }

        return $this->transactional(
            fn (): int => $this->updateDraftInternal(
                $saleId,
                $data,
                $userId
            )
        );
    }

    /**
     * Memperbarui draft beserta item dan biaya tambahan.
     * Semua perubahan dilakukan dalam transaksi yang sama.
     */
    private function updateDraftInternal(
        int $saleId,
        array $data,
        int $userId
    ): int {
        // Lock header dan validasi hak akses organisasi/unit.
        $sale = $this->lockSaleHeader($saleId, $userId);

        // Hanya draft yang boleh diedit.
        // Transaksi held harus di-resume terlebih dahulu.
        if (($sale['status'] ?? null) !== 'draft') {
            throw new ConflictException(
                'Hanya transaksi draft yang dapat diperbarui.'
            );
        }

        $branch = $this->resolveBranchContext($userId);

        // Validasi item wajib tersedia.
        $items = $data['items'] ?? null;

        if (!is_array($items) || $items === []) {
            throw new InvalidArgumentException(
                'Item penjualan belum diisi.'
            );
        }

        if (count($items) > self::MAX_ITEMS) {
            throw new InvalidArgumentException(
                'Jumlah item melebihi batas ' . self::MAX_ITEMS . '.'
            );
        }

        // Jika customer_id tidak dikirim, pertahankan pelanggan sebelumnya.
        if (!array_key_exists('customer_id', $data)) {
            $data['customer_id'] = $sale['customer_id'] ?? null;
        }

        $customerId = $this->resolveCustomerId(
            $data,
            $branch['organization_id']
        );

        $customerType = $this->resolveCustomerPriceType($customerId);

        [$subtotal, $preparedItems] = $this->prepareItems(
            $items,
            $customerType
        );

        /*  // Validasi diskon transaksi.
         $headerDiscount = round(
             $this->numericValue(
                 $data['discount_amount'] ?? 0,
                 'Diskon transaksi'
             ),
             2
         );

         $this->assertNonNegative(
             $headerDiscount,
             'Diskon transaksi'
         );

         if ($headerDiscount > $subtotal) {
             throw new InvalidArgumentException(
                 'Diskon transaksi melebihi subtotal.'
             );
         }

         // Validasi pajak.
         $taxAmount = round(
             $this->numericValue(
                 $data['tax_amount'] ?? 0,
                 'Pajak'
             ),
             2
         );

         $this->assertNonNegative($taxAmount, 'Pajak'); */
        // Validasi diskon transaksi.
        $headerDiscount = round(
            $this->numericValue(
                $data['discount_amount'] ?? 0,
                'Diskon transaksi'
            ),
            2
        );

        $this->assertNonNegative($headerDiscount, 'Diskon transaksi');

        if ($headerDiscount > $subtotal) {
            throw new InvalidArgumentException(
                'Diskon transaksi melebihi subtotal.'
            );
        }

        $this->assertDiscountWithinPolicy(
            $headerDiscount,
            $subtotal,
            $this->policy->maxHeaderDiscountPercent,
            'Diskon transaksi'
        );

        // Pajak.
        $taxAmount = $this->resolveTaxAmount($data, $subtotal, $headerDiscount);

        // Validasi biaya tambahan.
        $charges = $this->prepareAdditionalCharges(
            $data['additional_charges'] ?? []
        );

        $chargesTotal = round(
            array_sum(array_column($charges, 'amount')),
            2
        );

        // Hitung ulang total di server.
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

        $now = $this->nowString();

        // Tanggal tetap menggunakan tanggal lama jika tidak dikirim.
        $saleDate = array_key_exists('sale_date', $data)
            ? $this->normalizeDate($data['sale_date'])
            : (string) $sale['sale_date'];

        $notes = array_key_exists('notes', $data)
            ? $this->nullableString($data['notes'])
            : ($sale['notes'] ?? null);

        // Update header.
        $updated = $this->db->table('sales')
            ->where('id', $saleId)
            ->where('organization_id', $branch['organization_id'])
            ->where('organization_unit_id', $branch['unit_id'])
            ->where('status', 'draft')
            ->update([
                'customer_id'     => $customerId,
                'sale_date'       => $saleDate,
                'subtotal'        => $subtotal,
                'discount_amount' => $headerDiscount,
                'tax_amount'      => $taxAmount,
                'total_amount'    => $totalAmount,
                'notes'           => $notes,
                'updated_by'      => $userId,
                'updated_at'      => $now,
            ]);

        if ($updated === false) {
            throw new ConflictException(
                'Draft gagal diperbarui atau sudah berubah.'
            );
        }

        // Hapus item lama. Aman karena status masih draft dan belum diposting.
        $deletedItems = $this->db->table('sale_items')
            ->where('sale_id', $saleId)
            ->delete();

        if ($deletedItems === false) {
            throw new RuntimeException(
                'Gagal menghapus item transaksi sebelumnya.'
            );
        }

        // Hapus biaya tambahan lama.
        $deletedCharges = $this->db->table('sale_additional_charges')
            ->where('sale_id', $saleId)
            ->delete();

        if ($deletedCharges === false) {
            throw new RuntimeException(
                'Gagal menghapus biaya tambahan sebelumnya.'
            );
        }

        // Simpan ulang item dan biaya tambahan.
        $this->insertSaleItems(
            $saleId,
            $preparedItems,
            $now
        );

        $this->insertAdditionalCharges(
            $saleId,
            $charges,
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

        if (count($charges) > self::MAX_CHARGES) {
            throw new InvalidArgumentException(
                'Jumlah biaya tambahan melebihi batas ' . self::MAX_CHARGES . '.'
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
        $branch = $this->resolveBranchContext($userId);
        $sale = $this->lockSaleHeader($saleId, $userId);

        if (($sale['status'] ?? null) !== 'draft') {
            throw new ConflictException(
                'Hanya transaksi draft yang dapat diposting.'
            );
        }

        $items = $this->lockSaleItems($saleId);

        if ($items === []) {
            throw new BusinessRuleException(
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

        // Pembulatan terhadap total server yang sudah tersimpan.
        $payment = $this->applyPaidRounding($payment, $totalAmount);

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

        // Urutan lock deterministik (product_id, lalu id) mencegah deadlock
        // antar keranjang yang berisi produk sama dengan urutan berbeda.
        // Hanya urutan pemrosesan; urutan baris tersimpan tidak berubah.
        usort(
            $items,
            static fn (array $a, array $b): int => [
                (int) $a['product_id'],
                (int) $a['id'],
            ] <=> [
                (int) $b['product_id'],
                (int) $b['id'],
            ]
        );

        foreach ($items as $item) {
            $this->allocateStock($sale, $item, $userId);
        }

        $this->assertPostingIntegrity($saleId, $sale);


        $now = $this->nowString();

        $updated = $this->db->table('sales')
            ->where('id', $saleId)
            ->where('organization_id', (int) $sale['organization_id'])
            ->where('organization_unit_id', (int) $sale['organization_unit_id'])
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

        if ($paidAmount > 0) {
            $this->recordPayment(
                $sale,
                $paidAmount,
                $paymentMethod,
                $this->nullableString($payment['reference_number'] ?? null),
                $userId,
                $branch
            );
        }


        return true;
    }

    private function lockSaleHeader(int $saleId, int $userId): array
    {
        /* $sale = $this->db->query(
            'SELECT * FROM sales WHERE id = ? FOR UPDATE',
            [$saleId]
        )->getRowArray(); */

        $branch = $this->resolveBranchContext($userId);

        $sale = $this->db->query(
            'SELECT * FROM sales WHERE id = ? AND organization_id = ? FOR UPDATE',
            [$saleId, $branch['organization_id']]
        )->getRowArray();

        if (!$sale) {
            throw new SaleNotFoundException(
                'Transaksi penjualan tidak ditemukan.'
            );
        }

        $this->assertSaleAccess($sale, $userId, true);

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

    /**
     * Jaring pengaman sebelum commit: item teralokasi penuh, subtotal item
     * sama dengan header, dan kuantitas item sama dengan pergerakan stok.
     */
    private function assertPostingIntegrity(int $saleId, array $sale): void
    {
        $items = $this->db->query(
            'SELECT COALESCE(SUM(subtotal), 0)         AS subtotal_sum,
                    COALESCE(SUM(quantity_base), 0)    AS base_sum,
                    COALESCE(SUM(batch_id IS NULL), 0) AS unallocated
             FROM sale_items
             WHERE sale_id = ?',
            [$saleId]
        )->getRowArray();

        $moved = $this->db->query(
            "SELECT COALESCE(SUM(quantity_out), 0) AS out_sum
             FROM stock_movements
             WHERE reference_type = 'sale'
               AND reference_id = ?
               AND organization_id = ?
               AND organization_unit_id = ?
               AND movement_type = 'out'",
            [$saleId, (int) $sale['organization_id'], (int) $sale['organization_unit_id']]
        )->getRowArray();

        $problems = [];

        if ((int) ($items['unallocated'] ?? 0) > 0) {
            $problems[] = 'ada item tanpa batch';
        }

        if (
            abs((float) $items['subtotal_sum'] - (float) $sale['subtotal']) > 0.01
        ) {
            $problems[] = 'subtotal item tidak sama dengan subtotal transaksi';
        }

        if (
            abs((float) $items['base_sum'] - (float) $moved['out_sum']) > 0.001
        ) {
            $problems[] = 'kuantitas item tidak sama dengan pergerakan stok';
        }

        if ($problems !== []) {
            $this->logEvent('posting.integrity_failed', [
                'sale_id'  => $saleId,
                'problems' => $problems,
            ], 'error');

            throw new RuntimeException(
                'Verifikasi integritas transaksi gagal. Transaksi dibatalkan.'
            );
        }
    }

    // =========================================================
    // ACCESS CONTROL
    // =========================================================

    /**
 * Batas organisasi selalu ditegakkan. Mengubah transaksi hanya boleh dari
 * unit asalnya; membaca mengikuti SalesPolicy::$readScope.
 */
    private function assertSaleAccess(
        array $sale,
        int $userId,
        bool $mutating
    ): void {
        $branch = $this->resolveBranchContext($userId);

        if ((int) ($sale['organization_id'] ?? 0) !== $branch['organization_id']) {
            throw new SaleNotFoundException('Transaksi penjualan tidak ditemukan.');
        }

        $saleUnit = (int) ($sale['organization_unit_id'] ?? 0);

        if ($mutating) {
            if ($saleUnit !== $branch['unit_id']) {
                throw new SaleAccessDeniedException(
                    'Transaksi ini milik unit atau cabang lain. Pindah ke unit tersebut untuk melanjutkan.'
                );
            }
        } else {
            $allowed = $this->policy->readScope === 'memberships'
                ? $branch['visible_unit_ids']
                : [$branch['unit_id']];

            if (!in_array($saleUnit, $allowed, true)) {
                throw new SaleAccessDeniedException(
                    'Anda tidak berhak mengakses transaksi unit ini.'
                );
            }
        }

        if (
            $this->policy->saleAccessPolicy === 'creator'
            && (int) ($sale['created_by'] ?? 0) !== $userId
        ) {
            throw new SaleAccessDeniedException(
                'Anda tidak berhak mengakses transaksi ini.'
            );
        }
    }

    // =========================================================
    // HOLD / RESUME / CANCEL
    // =========================================================

    public function holdSale(int $saleId, int $userId): bool
    {
        return $this->transitionStatus(
            $saleId,
            $userId,
            ['draft'],
            static fn (): string => 'held',
            'Transaksi tidak dapat ditahan.'
        );
    }

    public function resumeSale(int $saleId, int $userId): bool
    {
        return $this->transitionStatus(
            $saleId,
            $userId,
            ['held'],
            static fn (): string => 'draft',
            'Transaksi tidak dapat dilanjutkan.'
        );
    }

    /**
     * @param bool $restoreHeld Dipertahankan demi kompatibilitas: draft
     *        dikembalikan ke 'held' alih-alih dibatalkan. Untuk menahan
     *        draft gunakan holdSale().
     */
    public function cancelSale(
        int $saleId,
        int $userId,
        bool $restoreHeld = false
    ): bool {
        return $this->transitionStatus(
            $saleId,
            $userId,
            ['draft', 'held'],
            static fn (string $current): string =>
                ($restoreHeld && $current === 'draft') ? 'held' : 'cancelled',
            'Hanya transaksi draft atau held yang dapat dibatalkan.'
        );
    }

    private function transitionStatus(
        int $saleId,
        int $userId,
        array $allowedFrom,
        Closure $resolveTarget,
        string $errorMessage
    ): bool {
        $this->assertPositiveId($saleId, 'Transaksi');
        $this->assertPositiveId($userId, 'Pengguna');

        return $this->transactional(function () use (
            $saleId,
            $userId,
            $allowedFrom,
            $resolveTarget,
            $errorMessage
        ): bool {
            /* $sale = $this->db->query(
                'SELECT id, status, created_by,organization_id, organization_unit_id
                 FROM sales
                 WHERE id = ?
                 FOR UPDATE',
                [$saleId]
            )->getRowArray(); */

            $branch = $this->resolveBranchContext($userId);

            $sale = $this->db->query(
                'SELECT id, status, created_by, organization_id, organization_unit_id
                 FROM sales
                 WHERE id = ?
                   AND organization_id = ?
                   AND organization_unit_id = ?
                 FOR UPDATE',
                [$saleId, $branch['organization_id'], $branch['unit_id']]
            )->getRowArray();

            if (!$sale) {
                throw new SaleNotFoundException(
                    'Transaksi penjualan tidak ditemukan.'
                );
            }

            $this->assertSaleAccess($sale, $userId, true);

            if (!in_array($sale['status'], $allowedFrom, true)) {
                throw new ConflictException($errorMessage);
            }

            $updated = $this->db->table('sales')
                ->where('id', $saleId)
                ->where('organization_id', $branch['organization_id'])
                ->where('organization_unit_id', $branch['unit_id'])
                ->where('status', $sale['status'])
                ->update([
                    'status'     => $resolveTarget($sale['status']),
                    'updated_by' => $userId,
                    'updated_at' => $this->nowString(),
                ]);

            if (!$updated || $this->db->affectedRows() !== 1) {
                throw new RuntimeException(
                    'Status transaksi gagal diperbarui.'
                );
            }

            return true;
        });
    }

    // =========================================================
    // SALES QUERIES
    // =========================================================

    public function getSales(array $filters, int $userId): array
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
            ->join(
                'customers c',
                'c.id = s.customer_id AND (c.organization_id IS NULL OR c.organization_id = s.organization_id)',
                'left',
                false
            );

        $search = trim((string) ($filters['search'] ?? ''));

        if ($search !== '') {
            $builder->groupStart()
                ->like('s.sale_number', $search)
                ->orLike('c.name', $search)
                ->groupEnd();
        }

        $status = trim((string) ($filters['status'] ?? ''));
        $branch = $this->resolveBranchContext($userId);

        $units = $this->policy->readScope === 'memberships'
            ? $branch['visible_unit_ids']
            : [$branch['unit_id']];
        /*
                $builder->where('s.organization_id', $branch['organization_id'])
                    ->whereIn('s.organization_unit_id', $units);

        */
        $builder->where('s.organization_id', $branch['organization_id'])
            ->whereIn('s.organization_unit_id', $units);

        if ($this->policy->saleAccessPolicy === 'creator') {
            $builder->where('s.created_by', $userId);
        }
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

    /**
     * @param int|null $userId Jika diisi, kebijakan akses transaksi diterapkan.
     */
    public function getSaleDetail(int $saleId, int $userId): ?array
    {
        $this->assertPositiveId($userId, 'Pengguna');

        if ($saleId < 1) {
            return null;
        }

        $branch = $this->resolveBranchContext($userId);
        $allowedUnits = $this->policy->readScope === 'memberships'
            ? $branch['visible_unit_ids']
            : [$branch['unit_id']];

        $sale = $this->db->table('sales s')
            ->select('s.*, c.name AS customer_name')
            ->join(
                'customers c',
                'c.id = s.customer_id AND (c.organization_id IS NULL OR c.organization_id = s.organization_id)',
                'left',
                false
            )
            ->where('s.id', $saleId)
            ->where('s.organization_id', $branch['organization_id'])
            ->whereIn('s.organization_unit_id', $allowedUnits)
            ->get()
            ->getRowArray();

        if (!$sale) {
            return null;
        }

        /* if ($userId !== null) {
            $this->assertSaleAccess($sale, $userId, false);
        } */
        $this->assertSaleAccess($sale, $userId, false);

        $batchUnitCondition = $this->policy->allowUnassignedStock
            ? '(pb.organization_unit_id = ' . (int) $sale['organization_unit_id']
                . ' OR pb.organization_unit_id IS NULL)'
            : 'pb.organization_unit_id = ' . (int) $sale['organization_unit_id'];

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
            ->join(
                'product_batches pb',
                'pb.id = si.batch_id'
                    . ' AND pb.organization_id = ' . (int) $sale['organization_id']
                    . ' AND ' . $batchUnitCondition,
                'left',
                false
            )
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

    /**
     * Pajak: server menghitung sendiri bila taxMode = 'server'.
     */
    private function resolveTaxAmount(
        array $data,
        float $subtotal,
        float $headerDiscount
    ): float {
        if ($this->policy->taxMode === 'server') {
            $base = max(0.0, $subtotal - $headerDiscount);

            return round($base * $this->policy->taxRatePercent / 100, 2);
        }

        $tax = round($this->numericValue($data['tax_amount'] ?? 0, 'Pajak'), 2);
        $this->assertNonNegative($tax, 'Pajak');

        return $tax;
    }

    private function assertDiscountWithinPolicy(
        float $discount,
        float $base,
        float $maxPercent,
        string $label
    ): void {
        if ($maxPercent >= 100.0 || $base <= 0) {
            return;
        }

        $limit = round($base * $maxPercent / 100, 2);

        if ($discount > $limit + 0.005) {
            throw new InvalidArgumentException(
                "{$label} melebihi batas {$maxPercent}%."
            );
        }
    }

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
        $unitMap = $this->loadSaleUnits($items);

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

            if ($quantity > self::MAX_QUANTITY) {
                throw new InvalidArgumentException(
                    'Jumlah produk terlalu besar.'
                );
            }

            if (($clientPrice !== null && $clientPrice < 0) || $discount < 0) {
                throw new InvalidArgumentException(
                    'Harga atau diskon tidak valid.'
                );
            }

            // Satu query: produk aktif sekaligus satuan jualnya.
            /*  $productUnit = $this->db->table('product_units pu')
                 ->select('pu.conversion_factor')
                 ->join('products p', 'p.id = pu.product_id')
                 ->where('pu.product_id', $productId)
                 ->where('pu.unit_id', $unitId)
                 ->where('pu.is_active', 1)
                 ->where('pu.is_sale_unit', 1)
                 ->where('p.is_active', 1)
                 ->where('p.deleted_at', null)
                 ->get()
                 ->getRowArray(); */

            // Satu query: produk aktif sekaligus satuan jualnya.
            $productUnit = $unitMap[$productId . ':' . $unitId] ?? null;

            if (!$productUnit) {
                $this->throwInvalidItemReference($productId);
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

            $this->assertDiscountWithinPolicy(
                $discount,
                $gross,
                $this->policy->maxItemDiscountPercent,
                'Diskon item'
            );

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
    * Satu query untuk seluruh item: [ "productId:unitId" => ['conversion_factor' => ...] ].
    */
    private function loadSaleUnits(array $items): array
    {
        $productIds = [];
        $unitIds = [];

        foreach ($items as $item) {
            if (!is_array($item)) {
                continue; // ditolak oleh validasi per item di prepareItems
            }

            $p = $item['product_id'] ?? null;
            $u = $item['unit_id'] ?? null;

            if (is_scalar($p) && ctype_digit((string) $p) && (int) $p > 0) {
                $productIds[(int) $p] = true;
            }

            if (is_scalar($u) && ctype_digit((string) $u) && (int) $u > 0) {
                $unitIds[(int) $u] = true;
            }
        }

        if ($productIds === [] || $unitIds === []) {
            return [];
        }

        $rows = $this->db->table('product_units pu')
            ->select('pu.product_id, pu.unit_id, pu.conversion_factor')
            ->join('products p', 'p.id = pu.product_id')
            ->whereIn('pu.product_id', array_keys($productIds))
            ->whereIn('pu.unit_id', array_keys($unitIds))
            ->where('pu.is_active', 1)
            ->where('pu.is_sale_unit', 1)
            ->where('p.is_active', 1)
            ->where('p.deleted_at', null)
            ->get()
            ->getResultArray();

        $map = [];

        foreach ($rows as $row) {
            $map[$row['product_id'] . ':' . $row['unit_id']] = $row;
        }

        return $map;
    }

    /**
     * Hanya dijalankan pada jalur gagal untuk memilih pesan yang tepat.
     */
    private function throwInvalidItemReference(int $productId): never
    {
        $product = $this->db->table('products')
            ->select('id')
            ->where('id', $productId)
            ->where('is_active', 1)
            ->where('deleted_at', null)
            ->get()
            ->getRowArray();

        throw new InvalidArgumentException(
            $product
                ? "Satuan penjualan tidak valid untuk produk ID {$productId}."
                : "Produk ID {$productId} tidak ditemukan atau tidak aktif."
        );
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
     * Menentukan harga satuan final sesuai SalesPolicy::$priceMode.
     * - off     : percaya unit_price klien.
     * - warn    : bandingkan dengan harga server, catat selisih, tetap
     *             pakai harga klien (masa uji saja).
     * - enforce : harga ditentukan server; harga klien yang berbeda
     *             ditolak, produk tanpa harga ditolak.
     */
    private function applyPricePolicy(
        int $productId,
        int $unitId,
        float $quantity,
        ?string $customerType,
        ?float $clientPrice
    ): float {
        $mode = $this->policy->priceMode;

        if ($mode === 'off') {
            if ($clientPrice === null) {
                throw new InvalidArgumentException(
                    'Harga produk wajib diisi.'
                );
            }

            return $clientPrice;
        }

        $enforce = $mode === 'enforce';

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

            $this->logEvent('price.server_missing', [
                'product_id'   => $productId,
                'unit_id'      => $unitId,
                'client_price' => $clientPrice,
            ], 'warning');

            return $clientPrice;
        }

        $serverPrice = round((float) $resolved['price'], 2);

        if (
            $clientPrice !== null
            && abs($clientPrice - $serverPrice) > $this->policy->priceTolerance
        ) {
            $this->logEvent('price.mismatch', [
                'product_id'   => $productId,
                'unit_id'      => $unitId,
                'client_price' => $clientPrice,
                'server_price' => $serverPrice,
                'mode'         => $mode,
            ], 'warning');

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

    /**
     * Alokasi stok FEFO per item. Batch dikunci bertahap (per potongan)
     * sesuai urutan FEFO dan berhenti begitu kuantitas terpenuhi, sehingga
     * produk dengan banyak batch tidak terkunci seluruhnya.
     *
     * Urutan FEFO: kedaluwarsa paling dekat lebih dulu, batch tanpa
     * kedaluwarsa paling akhir, lalu id terkecil.
     */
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

        $today = $this->today();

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
        $now = $this->nowString();

        // Kursor FEFO: (kunci kedaluwarsa, id). Batch tanpa expired_at
        // memakai kunci '9999-12-31' sehingga berada paling akhir.
        // Jika expired_at bertipe DATETIME, ganti literal menjadi
        // '1000-01-01 00:00:00' dan '9999-12-31 23:59:59'.
        $cursorKey = '1000-01-01';
        $cursorId = 0;
        $saleUnitId = (int) ($sale['organization_unit_id'] ?? 0);
        $saleOrgId = (int) ($sale['organization_id'] ?? 0);

        if ($saleUnitId < 1 || $saleOrgId < 1) {
            throw new RuntimeException('Transaksi tidak memiliki unit asal.');
        }

        /*         $unitClause = $this->policy->allowUnassignedStock
                    ? '(organization_unit_id = ? OR organization_unit_id IS NULL)'
                    : 'organization_unit_id = ?';
                     */

        $unitClause = $this->policy->allowUnassignedStock
            ? '(organization_unit_id = ? OR (organization_unit_id IS NULL AND organization_id = ' . $saleOrgId . '))'
            : 'organization_unit_id = ?';

        while ($remainingQuantity > self::EPSILON) {
            // Kunci satu potongan batch berikutnya sesuai urutan FEFO.
            $batches = $this->db->query(
                "SELECT *,
            COALESCE(expired_at, '9999-12-31') AS fefo_key
                FROM product_batches
                WHERE product_id = ?
                AND organization_id = ?
                AND {$unitClause}
                AND status = 'available'
                AND quantity_remaining > 0
                AND (expired_at IS NULL OR expired_at >= ?)
                AND (
                        COALESCE(expired_at, '9999-12-31') > ?
                        OR (
                            COALESCE(expired_at, '9999-12-31') = ?
                            AND id > ?
                        )
                )
                ORDER BY fefo_key ASC, id ASC
                LIMIT " . self::BATCH_LOCK_CHUNK . "
                FOR UPDATE",
                [$productId, $saleOrgId, $saleUnitId, $today, $cursorKey, $cursorKey, $cursorId]
            )->getResultArray();

            if ($batches === []) {
                break;
            }

            foreach ($batches as $batch) {
                // Kursor selalu maju, termasuk untuk batch yang dilewati,
                // sehingga potongan berikutnya tidak membaca ulang batch ini.
                $cursorKey = (string) $batch['fefo_key'];
                $cursorId = (int) $batch['id'];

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
                $batchUpdate = $this->db->table('product_batches')
                    ->where('id', (int) $batch['id'])
                    ->where('organization_id', $saleOrgId)
                    ->where('status', 'available');

                $batchUpdate->groupStart()
                    ->where('organization_unit_id', $saleUnitId);
                if ($this->policy->allowUnassignedStock) {
                    $batchUpdate->orWhere('organization_unit_id', null);
                }
                $batchUpdate->groupEnd();

                $updated = $batchUpdate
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
                        'organization_id'      => $saleOrgId,
                        'organization_unit_id' => $saleUnitId,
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
        }

        if ($remainingQuantity > self::EPSILON) {
            $this->logEvent('stock.insufficient', [
                'sale_id'    => $saleId,
                'product_id' => $productId,
                'short_by'   => $remainingQuantity,
            ], 'warning');

            throw new InsufficientStockException($productId);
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

    private function resolveCustomerId(array $data, int $organizationId): ?int
    {
        $rawId = $data['customer_id'] ?? null;

        if ($rawId === null || $rawId === '') {
            return null;
        }

        $customerId = $this->positiveInteger($rawId, 'Pelanggan');

        // organization_id NULL = pelanggan dipakai bersama semua organisasi.
        $customer = $this->db->table('customers')
            ->select('id')
            ->where('id', $customerId)
            ->where('is_active', 1)
            ->groupStart()
                ->where('organization_id', null)
                ->orWhere('organization_id', $organizationId)
            ->groupEnd()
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

        $now = $this->nowString();
        $code = $this->generateCustomerCode();

        $inserted = $this->db->table('customers')->insert([
            'code'          => $code,
            'name'          => $name,
            'organization_id' => (int) $sale['organization_id'],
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
                throw new BusinessRuleException(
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
            throw new BusinessRuleException(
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

    /**
     * Pembulatan pembayaran lunas terhadap total server (toleransi kecil).
     * Menggantikan normalizePaidRounding/estimateTotalFromData lama:
     * total tidak lagi dihitung dua kali dari harga klien.
     */
    private function applyPaidRounding(array $payment, float $total): array
    {
        if (($payment['settlement_mode'] ?? '') !== 'paid') {
            return $payment;
        }

        $paid = round(
            $this->numericValue(
                $payment['amount'] ?? 0,
                'Jumlah pembayaran'
            ),
            2
        );

        $delta = abs($paid - $total);

        if (
            $delta > self::EPSILON
            && $delta <= self::MAX_PAYMENT_ROUNDING_TOLERANCE
        ) {
            $payment['amount'] = $total;
            $payment['applied_amount'] = $total;
        }

        return $payment;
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
        int $userId,
        array $branch
    ): void {
        $amount = round($amount, 2);

        $this->assertPositiveId((int) ($sale['id'] ?? 0), 'Referensi penjualan');
        $this->assertPositiveId($userId, 'Pengguna');

        if (!is_finite($amount) || $amount <= 0) {
            throw new InvalidArgumentException(
                'Nominal pembayaran harus lebih besar dari nol.'
            );
        }

        if (!in_array($method, self::PAYMENT_METHODS, true)) {
            throw new InvalidArgumentException('Metode pembayaran tidak valid.');
        }

        $now = $this->nowString();
        $organizationId = (int) $sale['organization_id'];
        $unitId = (int) $sale['organization_unit_id'];

        if (!empty($sale['customer_id'])) {
            $paymentNumber = $this->documentNumbers->next(
                'customer_payment',
                $branch['unit_code'],
                $organizationId,
                $unitId
            );

            $paymentInserted = $this->db
                ->table('customer_payments')
                ->insert([
                    'payment_number'        => $paymentNumber,
                    'customer_id'           => (int) $sale['customer_id'],
                    'sale_id'               => (int) $sale['id'],
                    'distribution_order_id' => null,
                    'organization_id'       => $organizationId,
                    'organization_unit_id'  => $unitId,
                    'payment_date'          => $this->today(),
                    'amount'                => $amount,
                    'payment_method'        => $method,
                    'reference_number'      => $referenceNumber,
                    'notes'                 => 'Pembayaran POS ' . $sale['sale_number'],
                    'created_by'            => $userId,
                    'created_at'            => $now,
                ]);

            if (!$paymentInserted) {
                throw new RuntimeException('Gagal mencatat pembayaran pelanggan.');
            }
        }

        $transactionNumber = $this->documentNumbers->next(
            'cash_transaction',
            $branch['unit_code'],
            $organizationId,
            $unitId
        );

        $cashInserted = $this->db
            ->table('cash_transactions')
            ->insert([
                'transaction_number'   => $transactionNumber,
                'transaction_date'     => $now,
                'transaction_type'     => 'in',
                'reference_type'       => 'sale',
                'reference_id'         => (int) $sale['id'],
                'organization_id'      => $organizationId,
                'organization_unit_id' => $unitId,
                'description'          => 'Pembayaran POS ' . $sale['sale_number'],
                'amount'               => $amount,
                'payment_method'       => $method,
                'created_by'           => $userId,
                'created_at'           => $now,
            ]);

        if (!$cashInserted) {
            throw new RuntimeException('Gagal mencatat transaksi kas masuk.');
        }
    }

    // =========================================================
    // NUMBER GENERATION
    // =========================================================

    /**
     * @deprecated Mem-bypass sistem reservasi. Gunakan reserveSaleNumber().
     */
    public function generateSaleNumber(): string
    {
        // Legacy endpoint compatibility: tetap wajib memakai organisasi aktif.
        $userId = (int) (service('authResolver')->getAuthenticatedUser()?->id ?? 0);
        if ($userId < 1) {
            throw new BusinessRuleException('User tidak terautentikasi.');
        }

        $branch = $this->resolveBranchContext($userId);

        for ($attempt = 0; $attempt < self::MAX_NUMBER_ATTEMPTS; $attempt++) {
            $number = 'POS-'
                . $this->now()->format('Ymd-His')
                . '-'
                . random_int(100000, 999999);

            $exists = $this->db->table('sales')
                ->where('organization_id', $branch['organization_id'])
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
            $code = 'TMP'
                . $this->now()->format('ymd')
                . random_int(1000, 9999);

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




    private function normalizeHashValue(mixed $value): mixed
    {
        if (is_array($value)) {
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

        // 10000, 10000.0, "10000", "10000.00" menghasilkan representasi sama.
        if (is_int($value)) {
            return (string) $value;
        }

        if (is_float($value)) {
            return $this->canonicalDecimal(sprintf('%.6F', $value));
        }

        if (is_string($value)) {
            $trimmed = trim($value);

            return preg_match('/^-?\d+\.\d+$/', $trimmed) === 1
                ? $this->canonicalDecimal($trimmed)
                : $trimmed;
        }

        return $value;
    }

    private function canonicalDecimal(string $value): string
    {
        $value = rtrim(rtrim($value, '0'), '.');

        return ($value === '' || $value === '-') ? '0' : $value;
    }

    // =========================================================
    // DATE NORMALIZATION
    // =========================================================

    private function normalizeDate(mixed $value): string
    {
        $now = $this->now();

        if ($value === null || trim((string) $value) === '') {
            return $now->format('Y-m-d H:i:s');
        }

        $text = trim((string) $value);
        $tz = $now->getTimezone();
        $date = null;

        $formats = [
            'Y-m-d H:i:s',
            'Y-m-d H:i',
            'Y-m-d\TH:i:s',
            'Y-m-d\TH:i:s.v',
            'Y-m-d\TH:i:sp',   // dengan offset atau Z
            'Y-m-d\TH:i:s.vp',
        ];

        foreach ($formats as $format) {
            $candidate = DateTimeImmutable::createFromFormat('!' . $format, $text, $tz);
            $errors = DateTimeImmutable::getLastErrors();

            if (
                $candidate !== false
                && (
                    $errors === false
                    || ($errors['warning_count'] === 0 && $errors['error_count'] === 0)
                )
            ) {
                $date = $candidate;
                break;
            }
        }

        if ($date === null) {
            throw new InvalidArgumentException(
                'Format tanggal penjualan tidak valid.'
            );
        }

        // Bandingkan dalam zona waktu aplikasi.
        $date = $date->setTimezone($tz);

        /*  if (
             $date->format('Y-m-d') !== $now->format('Y-m-d')
             || $date > $now->modify('+5 minutes')
         ) {
             throw new InvalidArgumentException(
                 'Tanggal penjualan POS harus hari ini.'
             );
         } */

        $maxAge = max(0, $this->policy->saleDateMaxAgeHours);

        $tooOld = $maxAge > 0
            ? $date < $now->modify("-{$maxAge} hours")
            : $date->format('Y-m-d') !== $now->format('Y-m-d');

        if ($tooOld || $date > $now->modify('+5 minutes')) {
            throw new InvalidArgumentException(
                $maxAge > 0
                    ? "Tanggal penjualan POS tidak boleh lebih dari {$maxAge} jam yang lalu."
                    : 'Tanggal penjualan POS harus hari ini.'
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

        $today = $this->now()->setTime(0, 0, 0);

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

    /**
     * Angka desimal biasa saja: menolak notasi eksponen ("1e3"), heksadesimal,
     * koma, dan nilai di luar batas.
     */
    private function numericValue(
        mixed $value,
        string $label
    ): float {
        if (is_string($value)) {
            $value = trim($value);

            if (preg_match('/^-?(\d+(\.\d+)?|\.\d+)$/', $value) !== 1) {
                throw new InvalidArgumentException(
                    "{$label} harus berupa angka."
                );
            }
        } elseif (!is_int($value) && !is_float($value)) {
            throw new InvalidArgumentException(
                "{$label} harus berupa angka."
            );
        }

        $number = (float) $value;

        if (!is_finite($number) || abs($number) > self::MAX_ABS_VALUE) {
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
     * Menjalankan callback dalam satu transaksi, dengan retry otomatis
     * untuk deadlock (1213) dan lock wait timeout (1205).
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

        for ($attempt = 1; ; $attempt++) {
            try {
                return $this->runInTransaction($callback);
            } catch (Throwable $e) {
                if (
                    $attempt >= self::MAX_TRANSACTION_ATTEMPTS
                    || !$this->isRetryableDbError($e)
                ) {
                    throw $this->sanitizeException($e);
                }

                $this->logEvent('tx.retry', [
                    'attempt' => $attempt,
                    'error'   => $e->getMessage(),
                ], 'warning');

                usleep(random_int(20_000, 80_000) * $attempt);
            }
        }
    }

    private function runInTransaction(callable $callback): mixed
    {
        if ($this->policy->isolationLevel !== null) {
            // Berlaku untuk transaksi berikutnya saja.
            $this->db->query(
                'SET TRANSACTION ISOLATION LEVEL ' . $this->policy->isolationLevel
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

    /** 1213 deadlock, 1205 lock wait timeout. */
    private function isRetryableDbError(Throwable $e): bool
    {
        for ($x = $e; $x !== null; $x = $x->getPrevious()) {
            if (in_array((int) $x->getCode(), [1213, 1205], true)) {
                return true;
            }

            $message = strtolower($x->getMessage());

            if (
                str_contains($message, 'deadlock found')
                || str_contains($message, 'lock wait timeout exceeded')
            ) {
                return true;
            }
        }

        return false;
    }

    /**
     * Error DB mentah tidak boleh sampai ke klien; detail masuk log saja.
     */
    private function sanitizeException(Throwable $e): Throwable
    {
        if ($e instanceof DatabaseException) {
            $this->logEvent('db.error', [
                'error' => $e->getMessage(),
            ], 'error');

            return new RuntimeException(
                'Terjadi kesalahan pada database. Silakan coba lagi.',
                0,
                $e
            );
        }

        return $e;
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

    // =========================================================
    // MAINTENANCE (dipanggil dari job terjadwal)
    // =========================================================

    /**
     * Batalkan reservasi nomor yang menggantung melebihi TTL.
     */
    public function abandonStaleReservations(): int
    {
        return $this->saleNumberService->abandonStale(
            $this->policy->reservationTtlHours
        );
    }

    /**
     * Hapus kunci idempotensi lama yang sudah terikat ke transaksi.
     */
    public function purgeOldSyncRequests(): int
    {
        $cutoff = $this->now()
            ->modify('-' . max(1, $this->policy->syncRequestRetentionDays) . ' days')
            ->format('Y-m-d H:i:s');

        $total = 0;

        do {
            $this->db->query(
                'DELETE FROM sale_sync_requests
                 WHERE sale_id IS NOT NULL
                   AND created_at < ?
                 LIMIT 1000',
                [$cutoff]
            );

            $deleted = (int) $this->db->affectedRows();
            $total += $deleted;
        } while ($deleted === 1000);

        return $total;
    }
}
