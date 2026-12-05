<?php

declare(strict_types=1);

namespace Modules\Core\Services;

use CodeIgniter\Database\BaseConnection;
use InvalidArgumentException;
use RuntimeException;

final class DocumentNumberService
{
    private const MAX_SEQUENCE = 999999;

    private readonly \Closure $clock;

    /** @var array<string,string> */
    private array $prefixCache = [];

    public function __construct(
        private readonly BaseConnection $db,
        ?\Closure $clock = null
    ) {
        $this->clock = $clock
            ?? static fn (): \DateTimeImmutable => new \DateTimeImmutable('now');
    }

    /**
     * Allocate the next document number.
     *
     * Must be called inside an active database transaction.
     *
     * Tanpa organisasi/unit: counter lama per kode lokasi (kompatibel).
     * Dengan organisasi dan unit: counter per (organisasi, unit). Kode lokasi
     * hanya dipakai pada teks nomor, jadi penggantian kode unit tidak
     * mengulang urutan dan kode yang sama di organisasi berbeda tidak
     * berbagi counter.
     *
     * Example: POS-CAB-MAJ-20261202-000001
     */
    public function next(
        string $documentType,
        string $locationCode,
        ?int $organizationId = null,
        ?int $organizationUnitId = null
    ): string {
        $documentType = strtolower(trim($documentType));
        $locationCode = strtoupper(trim($locationCode));

        $this->validateDocumentType($documentType);
        $this->validateLocationCode($locationCode);
        $this->assertActiveTransaction();

        if ($organizationId === null && $organizationUnitId === null) {
            $scope = [
                'organization_id'      => 0,
                'organization_unit_id' => 0,
                'location_code'        => $locationCode,
            ];
        } else {
            if (($organizationId ?? 0) < 1 || ($organizationUnitId ?? 0) < 1) {
                throw new InvalidArgumentException(
                    'Organisasi dan unit harus diisi bersamaan dan valid.'
                );
            }

            $scope = [
                'organization_id'      => $organizationId,
                'organization_unit_id' => $organizationUnitId,
                'location_code'        => '',
            ];
        }

        // Satu sumber waktu untuk date_key dan timestamp.
        $now = new \DateTimeImmutable('now');

        $dateKey = $now->format('Ymd');
        $timestamp = $now->format('Y-m-d H:i:s');

        $prefix = $this->getActivePrefix($documentType);

        $this->ensureCounterExists($documentType, $dateKey, $scope, $timestamp);

        $nextNumber = $this->lockCounter($documentType, $dateKey, $scope);

        if ($nextNumber < 1 || $nextNumber > self::MAX_SEQUENCE) {
            throw new RuntimeException(
                'Batas nomor dokumen harian telah tercapai.'
            );
        }

        $this->incrementCounter(
            $documentType,
            $dateKey,
            $scope,
            $nextNumber,
            $timestamp
        );

        return sprintf(
            '%s-%s-%s-%06d',
            $prefix,
            $locationCode,
            $dateKey,
            $nextNumber
        );
    }

    /**
     * Ensure allocation runs inside a transaction.
     * Pada driver MySQLi CI4, transBegin() mematikan autocommit.
     */
    /*  private function assertActiveTransaction(): void
     {
         $query = $this->db->query('SELECT @@autocommit AS ac');

         if ($query === false) {
             $this->throwDatabaseError('Memeriksa status transaksi');
         }

         $row = $query->getRowArray();

         if ((int) ($row['ac'] ?? 1) !== 0) {
             throw new RuntimeException(
                 'DocumentNumberService::next() harus dipanggil di dalam transaksi database.'
             );
         }
     }
 */
    private function assertActiveTransaction(): void
    {
        if ($this->db->transDepth < 1) {
            throw new RuntimeException(
                'DocumentNumberService::next() harus dipanggil di dalam transaksi database.'
            );
        }
    }
    /**
     * Retrieve active document prefix.
     */
    private function getActivePrefix(string $documentType): string
    {
        if (isset($this->prefixCache[$documentType])) {
            return $this->prefixCache[$documentType];
        }

        $query = $this->db->query(
            'SELECT prefix
             FROM document_number_types
             WHERE document_type = ?
               AND is_active = 1
             LIMIT 1',
            [$documentType]
        );

        if ($query === false) {
            $this->throwDatabaseError('Membaca konfigurasi prefix');
        }

        $row = $query->getRowArray();

        if ($row === null) {
            throw new RuntimeException(
                "Jenis dokumen '{$documentType}' tidak terdaftar atau tidak aktif."
            );
        }

        $prefix = strtoupper(trim((string) ($row['prefix'] ?? '')));

        if (
            $prefix === ''
            || preg_match('/^[A-Z][A-Z0-9]{0,9}$/', $prefix) !== 1
        ) {
            throw new RuntimeException(
                "Prefix untuk jenis dokumen '{$documentType}' tidak valid."
            );
        }

        return $prefix;
    }

    /**
     * Create counter row if it does not exist.
     *
     * Requires primary key on:
     * (document_type, date_key, organization_id, organization_unit_id, location_code)
     *
     * @param array{organization_id:int,organization_unit_id:int,location_code:string} $scope
     */
    private function ensureCounterExists(
        string $documentType,
        string $dateKey,
        array $scope,
        string $timestamp
    ): void {
        $result = $this->db->query(
            'INSERT INTO document_number_counters
                (
                    document_type,
                    date_key,
                    organization_id,
                    organization_unit_id,
                    location_code,
                    next_number,
                    created_at,
                    updated_at
                )
             VALUES (?, ?, ?, ?, ?, 1, ?, ?)
             ON DUPLICATE KEY UPDATE
                updated_at = updated_at',
            [
                $documentType,
                $dateKey,
                $scope['organization_id'],
                $scope['organization_unit_id'],
                $scope['location_code'],
                $timestamp,
                $timestamp,
            ]
        );

        if ($result === false) {
            $this->throwDatabaseError('Membuat counter nomor dokumen');
        }
    }

    /**
     * Lock counter row and retrieve the next available number.
     *
     * @param array{organization_id:int,organization_unit_id:int,location_code:string} $scope
     */
    private function lockCounter(
        string $documentType,
        string $dateKey,
        array $scope
    ): int {
        $query = $this->db->query(
            'SELECT next_number
             FROM document_number_counters
             WHERE document_type = ?
               AND date_key = ?
               AND organization_id = ?
               AND organization_unit_id = ?
               AND location_code = ?
             FOR UPDATE',
            [
                $documentType,
                $dateKey,
                $scope['organization_id'],
                $scope['organization_unit_id'],
                $scope['location_code'],
            ]
        );

        if ($query === false) {
            $this->throwDatabaseError('Mengunci counter nomor dokumen');
        }

        $row = $query->getRowArray();

        if ($row === null) {
            throw new RuntimeException(
                'Counter nomor dokumen tidak ditemukan setelah proses insert.'
            );
        }

        return (int) $row['next_number'];
    }

    /**
     * Increment counter using a guarded atomic update.
     *
     * @param array{organization_id:int,organization_unit_id:int,location_code:string} $scope
     */
    private function incrementCounter(
        string $documentType,
        string $dateKey,
        array $scope,
        int $currentNumber,
        string $timestamp
    ): void {
        $result = $this->db->query(
            'UPDATE document_number_counters
             SET
                next_number = next_number + 1,
                updated_at = ?
             WHERE document_type = ?
               AND date_key = ?
               AND organization_id = ?
               AND organization_unit_id = ?
               AND location_code = ?
               AND next_number = ?',
            [
                $timestamp,
                $documentType,
                $dateKey,
                $scope['organization_id'],
                $scope['organization_unit_id'],
                $scope['location_code'],
                $currentNumber,
            ]
        );

        if ($result === false) {
            $this->throwDatabaseError('Memperbarui counter nomor dokumen');
        }

        if ($this->db->affectedRows() !== 1) {
            throw new RuntimeException(
                'Counter nomor dokumen gagal diperbarui secara konsisten.'
            );
        }
    }

    private function throwDatabaseError(string $operation): never
    {
        $error = $this->db->error();

        log_message('error', sprintf(
            'doc_number.db_error operation="%s" code=%s message=%s',
            $operation,
            $error['code'] ?? 'UNKNOWN',
            $error['message'] ?? 'Unknown database error'
        ));

        throw new RuntimeException(
            'Terjadi kesalahan pada database saat membuat nomor dokumen.',
            (int) ($error['code'] ?? 0)
        );
    }

    private function validateDocumentType(string $documentType): void
    {
        if (
            $documentType === ''
            || strlen($documentType) > 30
            || preg_match('/^[a-z][a-z0-9_]*$/', $documentType) !== 1
        ) {
            throw new InvalidArgumentException('Jenis dokumen tidak valid.');
        }
    }

    private function validateLocationCode(string $locationCode): void
    {
        if (
            $locationCode === ''
            || strlen($locationCode) > 20
            || preg_match('/^[A-Z0-9_-]+$/', $locationCode) !== 1
        ) {
            throw new InvalidArgumentException('Kode lokasi tidak valid.');
        }
    }
}
