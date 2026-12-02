<?php

declare(strict_types=1);

namespace Modules\Sales\Services;

use CodeIgniter\Database\BaseConnection;
use RuntimeException;
use Throwable;
use Modules\Core\Services\DocumentNumberService;

final class SaleNumberService
{
    private const MAX_ALLOCATION_ATTEMPTS = 1000;

    private readonly DocumentNumberService $documentNumberService;

    public function __construct(
        private readonly BaseConnection $db
    ) {
        $this->documentNumberService = new DocumentNumberService($db);
    }

    /**
     * Reserve a number for one POS transaction session.
     *
     * Same reservation_key always refers to the same reservation.
     *
     */
    public function reserve(
        string $reservationKey,
        int $userId,
        ?string $manualNumber,
        string $locationCode
    ): array {
        $reservationKey = trim($reservationKey);

        $manualNumber = $manualNumber !== null
            ? trim($manualNumber)
            : null;

        $locationCode = $this->normalizeLocationCode($locationCode);

        $this->validateReservationKey($reservationKey);

        if ($userId < 1) {
            throw new RuntimeException('User tidak valid.');
        }

        if ($manualNumber === '') {
            $manualNumber = null;
        }

        if ($manualNumber !== null) {
            $this->validateManualNumber($manualNumber);
        }

        $this->begin();

        try {
            $existing = $this->db->query(
                'SELECT *
                 FROM sales_number_reservations
                 WHERE reservation_key = ?
                 FOR UPDATE',
                [$reservationKey]
            )->getRowArray();

            if ($existing !== null) {
                if ((int) $existing['user_id'] !== $userId) {
                    throw new RuntimeException(
                        'Reservasi nomor tidak dimiliki pengguna ini.'
                    );
                }

                if (
                    $manualNumber !== null
                    && $existing['sale_number'] !== $manualNumber
                ) {
                    throw new RuntimeException(
                        'Nomor transaksi pada reservasi tidak dapat diganti.'
                    );
                }

                if ($existing['status'] === 'abandoned') {
                    throw new RuntimeException(
                        'Reservasi nomor sudah dibatalkan dan tidak dapat digunakan kembali.'
                    );
                }

                if (
                    strtoupper((string) $existing['location_code'])
                    !== $locationCode
                ) {
                    throw new RuntimeException(
                        'Konteks lokasi berubah. Silakan buat transaksi baru.'
                    );
                }

                if (!in_array(
                    $existing['status'],
                    ['reserved', 'consumed'],
                    true
                )) {
                    throw new RuntimeException(
                        'Status reservasi nomor tidak valid.'
                    );
                }

                $this->commit();

                return [
                    'sale_number' => $existing['sale_number'],
                    'reservation_key' => $reservationKey,
                    'status' => $existing['status'],
                    'sale_id' => $existing['sale_id'] !== null
                        ? (int) $existing['sale_id']
                        : null,
                ];
            }

            if ($manualNumber !== null) {
                $number = $manualNumber;

                $this->assertNumberAvailable($number);
            } else {
                $number = $this->allocateNextNumber($locationCode);
            }

            $now = date('Y-m-d H:i:s');

            $this->db->table('sales_number_reservations')->insert([
                'reservation_key' => $reservationKey,
                'sale_number' => $number,
                'user_id' => $userId,
                'location_code' => $locationCode,
                'sale_id' => null,
                'status' => 'reserved',
                'created_at' => $now,
                'updated_at' => $now,
            ]);

            $this->commit();

            return [
                'sale_number' => $number,
                'reservation_key' => $reservationKey,
                'status' => 'reserved',
                'sale_id' => null,
            ];
        } catch (Throwable $e) {
            $this->rollback();

            throw $e;
        }
    }

    /**
     * Validate a reservation before inserting the sales row.
     *
     * Must be called inside the sales transaction.
     */
    public function assertReservation(
        string $reservationKey,
        string $saleNumber,
        int $userId
    ): array {
        $reservationKey = trim($reservationKey);
        $saleNumber = trim($saleNumber);

        $this->validateReservationKey($reservationKey);
        $this->validateManualNumber($saleNumber);

        $reservation = $this->db->query(
            'SELECT *
             FROM sales_number_reservations
             WHERE reservation_key = ?
             FOR UPDATE',
            [$reservationKey]
        )->getRowArray();

        if ($reservation === null) {
            throw new RuntimeException(
                'Reservasi nomor transaksi tidak ditemukan. Silakan buat transaksi baru.'
            );
        }

        if ((int) $reservation['user_id'] !== $userId) {
            throw new RuntimeException(
                'Reservasi nomor transaksi tidak valid untuk pengguna ini.'
            );
        }

        if ($reservation['status'] !== 'reserved') {
            throw new RuntimeException(
                'Nomor transaksi sudah tidak dapat digunakan.'
            );
        }

        if ($reservation['sale_number'] !== $saleNumber) {
            throw new RuntimeException(
                'Nomor transaksi tidak sesuai dengan nomor yang direservasi.'
            );
        }



        return $reservation;
    }

    /**
     * Consume reservation after sales row insertion.
     *
     * Must run in the same DB transaction as sales insertion.
     */
    public function consume(
        string $reservationKey,
        int $saleId
    ): void {
        $reservationKey = trim($reservationKey);

        $this->validateReservationKey($reservationKey);

        if ($saleId < 1) {
            throw new RuntimeException(
                'ID transaksi tidak valid untuk reservasi.'
            );
        }

        $reservation = $this->db->query(
            'SELECT id, sale_id, status
         FROM sales_number_reservations
         WHERE reservation_key = ?
         FOR UPDATE',
            [$reservationKey]
        )->getRowArray();

        if ($reservation === null) {
            throw new RuntimeException(
                'Reservasi nomor transaksi tidak ditemukan.'
            );
        }

        if ($reservation['status'] !== 'reserved') {
            throw new RuntimeException(
                'Reservasi nomor transaksi sudah tidak aktif.'
            );
        }

        if ($reservation['sale_id'] !== null) {
            throw new RuntimeException(
                'Reservasi nomor transaksi sudah terikat.'
            );
        }

        $now = date('Y-m-d H:i:s');

        $updated = $this->db->table('sales_number_reservations')
            ->where('id', (int) $reservation['id'])
            ->where('status', 'reserved')
            ->where('sale_id', null)
            ->update([
                'sale_id' => $saleId,
                'status' => 'consumed',
                'updated_at' => $now,
            ]);

        if (!$updated || $this->db->affectedRows() !== 1) {
            throw new RuntimeException(
                'Gagal mengikat reservasi nomor ke transaksi.'
            );
        }
    }

    /**
     * Abandon an unused reservation.
     *
     * The number remains permanently unavailable.
     */
    public function abandon(
        string $reservationKey,
        int $userId
    ): void {
        $reservationKey = trim($reservationKey);

        $this->validateReservationKey($reservationKey);

        if ($userId < 1) {
            throw new RuntimeException('User tidak valid.');
        }

        $this->db->table('sales_number_reservations')
            ->where('reservation_key', $reservationKey)
            ->where('user_id', $userId)
            ->where('status', 'reserved')
            ->update([
                'status' => 'abandoned',
                'updated_at' => date('Y-m-d H:i:s'),
            ]);
    }

    /**
 * Generate and reserve the next daily number
 * for the specified POS location.
 *
 * Counter allocation is handled by Core.
 */

    private function allocateNextNumber(
        string $locationCode
    ): string {
        for (
            $attempt = 0;
            $attempt < self::MAX_ALLOCATION_ATTEMPTS;
            $attempt++
        ) {
            $number = $this->documentNumberService->next(
                'sales',
                $locationCode
            );

            if ($this->db->transStatus() === false) {
                throw new RuntimeException(
                    'Transaksi database gagal saat mengalokasikan nomor.'
                );
            }

            if (!$this->numberExists($number)) {
                return $number;
            }
        }

        throw new RuntimeException(
            'Gagal mendapatkan nomor transaksi yang tersedia.'
        );
    }


    /**
     * Check both sales and all reservation statuses.
     */
    private function numberExists(string $number): bool
    {
        $usedInSales = $this->db->table('sales')
            ->where('sale_number', $number)
            ->countAllResults() > 0;

        if ($usedInSales) {
            return true;
        }

        return $this->db->table('sales_number_reservations')
            ->where('sale_number', $number)
            ->countAllResults() > 0;
    }

    /**
     * Reject manual numbers already used or reserved.
     */
    private function assertNumberAvailable(string $number): void
    {
        if (
            $this->db->table('sales')
                ->where('sale_number', $number)
                ->countAllResults() > 0
        ) {
            throw new RuntimeException(
                'Nomor transaksi sudah digunakan.'
            );
        }

        if (
            $this->db->table('sales_number_reservations')
                ->where('sale_number', $number)
                ->countAllResults() > 0
        ) {
            throw new RuntimeException(
                'Nomor transaksi sudah direservasi oleh transaksi lain.'
            );
        }
    }

    private function normalizeLocationCode(string $locationCode): string
    {
        $locationCode = strtoupper(trim($locationCode));

        if (
            $locationCode === ''
            || strlen($locationCode) > 20
            || ! preg_match('/^[A-Z0-9_-]+$/', $locationCode)
        ) {
            throw new \InvalidArgumentException(
                'Kode lokasi/POS hanya boleh berisi huruf, angka, underscore, dan tanda hubung dengan maksimal 20 karakter.'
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
            throw new RuntimeException(
                'Kunci reservasi transaksi tidak valid.'
            );
        }
    }

    private function validateManualNumber(string $number): void
    {
        if (
            $number === ''
            || strlen($number) > 40
            || preg_match('/^[A-Za-z0-9._\/-]+$/', $number) !== 1
        ) {
            throw new RuntimeException(
                'Nomor transaksi harus 1-40 karakter dan hanya berisi huruf, angka, titik, garis miring, atau tanda hubung.'
            );
        }
    }

    private function begin(): void
    {
        if (!$this->db->transBegin()) {
            throw new RuntimeException(
                'Gagal memulai transaksi reservasi nomor.'
            );
        }
    }

    private function commit(): void
    {
        if (!$this->db->transCommit()) {
            throw new RuntimeException(
                'Gagal menyimpan reservasi nomor.'
            );
        }
    }

    private function rollback(): void
    {
        $this->db->transRollback();
    }
}
