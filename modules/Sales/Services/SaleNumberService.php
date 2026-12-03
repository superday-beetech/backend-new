<?php

declare(strict_types=1);

namespace Modules\Sales\Services;

use CodeIgniter\Database\BaseConnection;
use InvalidArgumentException;
use Modules\Core\Services\DocumentNumberService;
use Modules\Sales\Exceptions\BusinessRuleException;
use Modules\Sales\Exceptions\ConflictException;
use Modules\Sales\Exceptions\SaleAccessDeniedException;
use RuntimeException;
use Throwable;

final class SaleNumberService
{
    private const MAX_ALLOCATION_ATTEMPTS = 20;
    private const MAX_RESERVE_ATTEMPTS = 3;

    // Maks. teoritis: prefix 10 + unit 20 + tanggal 8 + urut 6 + 3 tanda hubung = 47.
    private const MAX_NUMBER_LENGTH = 50;

    /* private readonly DocumentNumberService $documentNumberService;

    public function __construct(
        private readonly BaseConnection $db,
        private readonly ?string $isolationLevel = null,
        private readonly int $maxActiveReservations = 20
    ) {
        if (!in_array($isolationLevel, [null, 'READ COMMITTED', 'REPEATABLE READ'], true)) {
            throw new InvalidArgumentException('Isolation level tidak valid.');
        }

        $this->documentNumberService = new DocumentNumberService($db);
    } */
    private readonly DocumentNumberService $documentNumberService;
    private readonly \Closure $clock;

    public function __construct(
        private readonly BaseConnection $db,
        private readonly ?string $isolationLevel = null,
        private readonly int $maxActiveReservations = 20,
        ?\Closure $clock = null
    ) {
        if (!in_array($isolationLevel, [null, 'READ COMMITTED', 'REPEATABLE READ'], true)) {
            throw new InvalidArgumentException(
                'Isolation level tidak valid (null, READ COMMITTED, atau REPEATABLE READ).'
            );
        }

        $this->clock = $clock
            ?? static fn (): \DateTimeImmutable => new \DateTimeImmutable('now');

        $this->documentNumberService = new DocumentNumberService($db, $this->clock);
    }

    private function nowString(): string
    {
        return ($this->clock)()->format('Y-m-d H:i:s');
    }

    // =========================================================
    // RESERVE
    // =========================================================

    /**
     * Reserve a number for one POS transaction session, di dalam
     * satu organisasi dan unit. Same reservation_key = same reservation.
     */
    public function reserve(
        string $reservationKey,
        int $userId,
        ?string $manualNumber,
        int $organizationId,
        int $organizationUnitId,
        string $unitCode
    ): array {
        $reservationKey = trim($reservationKey);

        $manualNumber = $manualNumber !== null
            ? trim($manualNumber)
            : null;

        $unitCode = $this->normalizeLocationCode($unitCode);

        $this->validateReservationKey($reservationKey);

        if ($userId < 1) {
            throw new InvalidArgumentException('User tidak valid.');
        }

        if ($organizationId < 1 || $organizationUnitId < 1) {
            throw new InvalidArgumentException('Organisasi atau unit tidak valid.');
        }

        if ($manualNumber === '') {
            $manualNumber = null;
        }

        if ($manualNumber !== null) {
            $this->validateManualNumber($manualNumber);
        }

        for ($attempt = 1; ; $attempt++) {
            try {
                return $this->reserveOnce(
                    $reservationKey,
                    $userId,
                    $manualNumber,
                    $organizationId,
                    $organizationUnitId,
                    $unitCode
                );
            } catch (Throwable $e) {
                if (
                    $attempt >= self::MAX_RESERVE_ATTEMPTS
                    || !$this->isRetryableConflict($e)
                ) {
                    throw $e;
                }

                usleep(random_int(20_000, 80_000) * $attempt);
            }
        }
    }

    private function reserveOnce(
        string $reservationKey,
        int $userId,
        ?string $manualNumber,
        int $organizationId,
        int $organizationUnitId,
        string $unitCode
    ): array {
        if ($this->db->transDepth > 0) {
            throw new RuntimeException(
                'reserve() tidak boleh dipanggil di dalam transaksi database yang sedang aktif.'
            );
        }

        $this->begin();

        try {
            $existing = $this->db->query(
                'SELECT *
                 FROM sales_number_reservations
                 WHERE reservation_key = ?
                   AND organization_id = ?
                   AND organization_unit_id = ?
                 FOR UPDATE',
                [$reservationKey, $organizationId, $organizationUnitId]
            )->getRowArray();

            if ($existing !== null) {
                if ((int) $existing['user_id'] !== $userId) {
                    throw new SaleAccessDeniedException(
                        'Reservasi nomor tidak dimiliki pengguna ini.'
                    );
                }

                if (
                    (int) ($existing['organization_id'] ?? 0) !== $organizationId
                    || (int) ($existing['organization_unit_id'] ?? 0) !== $organizationUnitId
                ) {
                    throw new ConflictException(
                        'Organisasi atau unit aktif berubah. Silakan buat transaksi baru.'
                    );
                }

                if (
                    $manualNumber !== null
                    && $existing['sale_number'] !== $manualNumber
                ) {
                    throw new ConflictException(
                        'Nomor transaksi pada reservasi tidak dapat diganti.'
                    );
                }

                if ($existing['status'] === 'abandoned') {
                    throw new ConflictException(
                        'Reservasi nomor sudah dibatalkan dan tidak dapat digunakan kembali.'
                    );
                }

                if (!in_array(
                    $existing['status'],
                    ['reserved', 'consumed'],
                    true
                )) {
                    throw new ConflictException(
                        'Status reservasi nomor tidak valid.'
                    );
                }

                $this->commit();

                return [
                    'sale_number'     => $existing['sale_number'],
                    'reservation_key' => $reservationKey,
                    'status'          => $existing['status'],
                    'sale_id'         => $existing['sale_id'] !== null
                        ? (int) $existing['sale_id']
                        : null,
                ];
            }

            // Batas reservasi aktif per pengguna.
            $active = (int) ($this->db->query(
                "SELECT COUNT(*) AS c
                 FROM sales_number_reservations
                 WHERE user_id = ?
                   AND organization_id = ?
                   AND organization_unit_id = ?
                   AND status = 'reserved'",
                [$userId, $organizationId, $organizationUnitId]
            )->getRowArray()['c'] ?? 0);

            if ($active >= $this->maxActiveReservations) {
                throw new BusinessRuleException(
                    'Terlalu banyak reservasi nomor yang belum dipakai. '
                    . 'Selesaikan atau batalkan transaksi yang sedang berjalan.'
                );
            }

            if ($manualNumber !== null) {
                $number = $manualNumber;

                $this->assertNumberAvailable($organizationId, $number);
            } else {
                $number = $this->allocateNextNumber(
                    $organizationId,
                    $organizationUnitId,
                    $unitCode
                );
            }

            $now = $this->nowString();

            $inserted = $this->db->table('sales_number_reservations')->insert([
                'reservation_key'      => $reservationKey,
                'sale_number'          => $number,
                'user_id'              => $userId,
                'location_code'        => $unitCode,
                'organization_id'      => $organizationId,
                'organization_unit_id' => $organizationUnitId,
                'sale_id'              => null,
                'status'               => 'reserved',
                'created_at'           => $now,
                'updated_at'           => $now,
            ]);

            if (!$inserted) {
                throw new RuntimeException('Gagal menyimpan reservasi nomor.');
            }

            $this->commit();

            return [
                'sale_number'     => $number,
                'reservation_key' => $reservationKey,
                'status'          => 'reserved',
                'sale_id'         => null,
            ];
        } catch (Throwable $e) {
            $this->rollback();

            throw $e;
        }
    }

    // =========================================================
    // ASSERT / CONSUME / ABANDON
    // =========================================================

    /**
     * Validate a reservation before inserting the sales row.
     * Must be called inside the sales transaction.
     */
    public function assertReservation(
        string $reservationKey,
        string $saleNumber,
        int $userId,
        int $organizationId,
        int $organizationUnitId
    ): array {
        $reservationKey = trim($reservationKey);
        $saleNumber = trim($saleNumber);

        $this->validateReservationKey($reservationKey);
        $this->validateManualNumber($saleNumber);

        $reservation = $this->db->query(
            'SELECT *
             FROM sales_number_reservations
             WHERE reservation_key = ?
               AND organization_id = ?
               AND organization_unit_id = ?
             FOR UPDATE',
            [$reservationKey, $organizationId, $organizationUnitId]
        )->getRowArray();

        if ($reservation === null) {
            throw new BusinessRuleException(
                'Reservasi nomor transaksi tidak ditemukan. Silakan buat transaksi baru.'
            );
        }

        if ((int) $reservation['user_id'] !== $userId) {
            throw new SaleAccessDeniedException(
                'Reservasi nomor transaksi tidak valid untuk pengguna ini.'
            );
        }

        if (
            (int) ($reservation['organization_id'] ?? 0) !== $organizationId
            || (int) ($reservation['organization_unit_id'] ?? 0) !== $organizationUnitId
        ) {
            throw new ConflictException(
                'Nomor transaksi dibuat untuk organisasi atau unit lain. Silakan reservasi ulang.'
            );
        }

        if ($reservation['status'] !== 'reserved') {
            throw new ConflictException(
                'Nomor transaksi sudah tidak dapat digunakan.'
            );
        }

        if ($reservation['sale_number'] !== $saleNumber) {
            throw new ConflictException(
                'Nomor transaksi tidak sesuai dengan nomor yang direservasi.'
            );
        }

        return $reservation;
    }

    /**
     * Consume reservation after sales row insertion.
     * Must run in the same DB transaction as sales insertion.
     */
    public function consume(
        string $reservationKey,
        int $saleId,
        int $organizationId,
        int $organizationUnitId
    ): void {
        $reservationKey = trim($reservationKey);

        $this->validateReservationKey($reservationKey);

        if ($saleId < 1) {
            throw new InvalidArgumentException(
                'ID transaksi tidak valid untuk reservasi.'
            );
        }

        $reservation = $this->db->query(
            'SELECT id, sale_id, status
             FROM sales_number_reservations
             WHERE reservation_key = ?
               AND organization_id = ?
               AND organization_unit_id = ?
             FOR UPDATE',
            [$reservationKey, $organizationId, $organizationUnitId]
        )->getRowArray();

        if ($reservation === null) {
            throw new BusinessRuleException(
                'Reservasi nomor transaksi tidak ditemukan.'
            );
        }

        if ($reservation['status'] !== 'reserved') {
            throw new ConflictException(
                'Reservasi nomor transaksi sudah tidak aktif.'
            );
        }

        if ($reservation['sale_id'] !== null) {
            throw new ConflictException(
                'Reservasi nomor transaksi sudah terikat.'
            );
        }

        $updated = $this->db->table('sales_number_reservations')
            ->where('id', (int) $reservation['id'])
            ->where('organization_id', $organizationId)
            ->where('organization_unit_id', $organizationUnitId)
            ->where('status', 'reserved')
            ->where('sale_id', null)
            ->update([
                'sale_id'    => $saleId,
                'status'     => 'consumed',
                'updated_at' => $this->nowString(),
            ]);

        if (!$updated || $this->db->affectedRows() !== 1) {
            throw new RuntimeException(
                'Gagal mengikat reservasi nomor ke transaksi.'
            );
        }
    }

    /**
     * Abandon an unused reservation. The number remains permanently unavailable.
     */
    public function abandon(
        string $reservationKey,
        int $userId,
        int $organizationId,
        int $organizationUnitId
    ): bool {
        $reservationKey = trim($reservationKey);

        $this->validateReservationKey($reservationKey);

        if ($userId < 1) {
            throw new InvalidArgumentException('User tidak valid.');
        }

        $this->db->table('sales_number_reservations')
            ->where('reservation_key', $reservationKey)
            ->where('user_id', $userId)
            ->where('organization_id', $organizationId)
            ->where('organization_unit_id', $organizationUnitId)
            ->where('status', 'reserved')
            ->update([
                'status'     => 'abandoned',
                 'updated_at' => $this->nowString(),
            ]);

        return $this->db->affectedRows() === 1;
    }

    /**
     * Batalkan reservasi yang menggantung lebih lama dari batas jam.
     * Nomor tetap tidak dipakai ulang. Dipanggil dari job terjadwal.
     */
    /*  public function abandonStale(int $olderThanHours): int
     {
         $cutoff = date(
             'Y-m-d H:i:s',
             $this->nowString() - max(1, $olderThanHours) * 3600
         );

         $this->db->query(
             "UPDATE sales_number_reservations
              SET status = 'abandoned', updated_at = ?
              WHERE status = 'reserved'
                AND created_at < ?",
             [$this->nowString(), $cutoff]
         );

         return (int) $this->db->affectedRows();
     } */

    public function abandonStale(int $olderThanHours): int
    {
        $hours = max(1, $olderThanHours);
        $now = ($this->clock)();

        $cutoff = $now->modify("-{$hours} hours")->format('Y-m-d H:i:s');

        $this->db->query(
            "UPDATE sales_number_reservations
             SET status = 'abandoned', updated_at = ?
             WHERE status = 'reserved'
               AND created_at < ?",
            [$now->format('Y-m-d H:i:s'), $cutoff]
        );

        return (int) $this->db->affectedRows();
    }

    // =========================================================
    // NUMBER ALLOCATION
    // =========================================================

    /**
     * Generate and reserve the next daily number for the unit.
     * Counter allocation is handled by Core, per (organisasi, unit).
     */
    private function allocateNextNumber(
        int $organizationId,
        int $organizationUnitId,
        string $unitCode
    ): string {
        for (
            $attempt = 0;
            $attempt < self::MAX_ALLOCATION_ATTEMPTS;
            $attempt++
        ) {
            $number = $this->documentNumberService->next(
                'sales',
                $unitCode,
                $organizationId,
                $organizationUnitId
            );

            if ($this->db->transStatus() === false) {
                throw new RuntimeException(
                    'Transaksi database gagal saat mengalokasikan nomor.'
                );
            }

            /*  if (!$this->numberExists($organizationId, $number)) {
                 return $number;
             } */

            if (!$this->numberExists($organizationId, $number)) {
                if ($attempt > 0) {
                    log_message(
                        'warning',
                        "sale_number.counter_skipped attempts={$attempt} org={$organizationId} unit={$organizationUnitId}"
                    );
                }

                return $number;
            }

        }

        throw new RuntimeException(
            'Gagal mendapatkan nomor transaksi yang tersedia.'
        );
    }

    /**
     * Check both sales and all reservation statuses, within the organization.
     */
    private function numberExists(int $organizationId, string $number): bool
    {
        $usedInSales = $this->db->table('sales')
            ->where('organization_id', $organizationId)
            ->where('sale_number', $number)
            ->countAllResults() > 0;

        if ($usedInSales) {
            return true;
        }

        return $this->db->table('sales_number_reservations')
            ->where('organization_id', $organizationId)
            ->where('sale_number', $number)
            ->countAllResults() > 0;
    }

    /**
     * Reject manual numbers already used or reserved in the organization.
     */
    private function assertNumberAvailable(
        int $organizationId,
        string $number
    ): void {
        if (
            $this->db->table('sales')
                ->where('organization_id', $organizationId)
                ->where('sale_number', $number)
                ->countAllResults() > 0
        ) {
            throw new ConflictException('Nomor transaksi sudah digunakan.');
        }

        if (
            $this->db->table('sales_number_reservations')
                ->where('organization_id', $organizationId)
                ->where('sale_number', $number)
                ->countAllResults() > 0
        ) {
            throw new ConflictException(
                'Nomor transaksi sudah direservasi oleh transaksi lain.'
            );
        }
    }

    // =========================================================
    // VALIDATION
    // =========================================================

    private function normalizeLocationCode(string $locationCode): string
    {
        $locationCode = strtoupper(trim($locationCode));

        if (
            $locationCode === ''
            || strlen($locationCode) > 20
            || !preg_match('/^[A-Z0-9_-]+$/', $locationCode)
        ) {
            throw new InvalidArgumentException(
                'Kode unit hanya boleh berisi huruf, angka, underscore, dan tanda hubung dengan maksimal 20 karakter.'
            );
        }

        return $locationCode;
    }

    private function validateReservationKey(string $key): void
    {
        if (
            $key === ''
            || strlen($key) > 128
            || preg_match('/^[A-Za-z0-9._:-]+$/', $key) !== 1
        ) {
            throw new InvalidArgumentException(
                'Kunci reservasi transaksi tidak valid.'
            );
        }
    }

    private function validateManualNumber(string $number): void
    {
        if (
            $number === ''
            || strlen($number) > self::MAX_NUMBER_LENGTH
            || preg_match('/^[A-Za-z0-9._\/-]+$/', $number) !== 1
        ) {
            throw new InvalidArgumentException(
                'Nomor transaksi harus 1-' . self::MAX_NUMBER_LENGTH
                . ' karakter dan hanya berisi huruf, angka, titik, garis miring, atau tanda hubung.'
            );
        }
    }

    // =========================================================
    // TRANSACTION HELPERS
    // =========================================================

    /** 1213 deadlock, 1205 lock wait timeout, 1062 duplicate key. */
    private function isRetryableConflict(Throwable $e): bool
    {
        for ($x = $e; $x !== null; $x = $x->getPrevious()) {
            if (in_array((int) $x->getCode(), [1213, 1205, 1062], true)) {
                return true;
            }

            $message = strtolower($x->getMessage());

            if (
                str_contains($message, 'deadlock found')
                || str_contains($message, 'lock wait timeout exceeded')
                || str_contains($message, 'duplicate entry')
            ) {
                return true;
            }
        }

        return false;
    }

    private function begin(): void
    {
        if ($this->isolationLevel !== null) {
            $this->db->query(
                'SET TRANSACTION ISOLATION LEVEL ' . $this->isolationLevel
            );
        }

        if (!$this->db->transBegin()) {
            throw new RuntimeException(
                'Gagal memulai transaksi reservasi nomor.'
            );
        }
    }

    private function commit(): void
    {
        if (!$this->db->transCommit()) {
            throw new RuntimeException('Gagal menyimpan reservasi nomor.');
        }
    }

    private function rollback(): void
    {
        $this->db->transRollback();
    }
}
