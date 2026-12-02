<?php

declare(strict_types=1);

namespace Modules\Master\Repositories;

use Config\Database;
use DateTimeImmutable;
use DateTimeZone;
use LogicException;
use Modules\Core\Config\DatabaseConnect;
use Modules\Core\Exceptions\DomainException;
use RuntimeException;
use Throwable;

/**
 * Semantik periode harga (sejak patch ini):
 *
 * - is_active  : harga boleh dipakai secara administratif. TIDAK diubah
 *                saat sebuah versi harga "ditutup" karena digantikan.
 * - valid_from : awal berlaku (inklusif).
 * - valid_to   : akhir berlaku (eksklusif). NULL = belum ada akhir.
 *
 * Harga berlaku pada waktu t bila:
 *   is_active = 1 AND valid_from <= t AND (valid_to IS NULL OR t < valid_to)
 *
 * Baris "terbuka" (open) = is_active = 1 AND valid_to IS NULL. Hanya boleh
 * ada satu baris terbuka per (product, unit, customer_key, min_qty); dijaga
 * kolom generated open_key + unique key uq_product_prices_open di database.
 */
class ProductPriceRepository
{
    public const GENERAL_KEY = '__GENERAL__';

    private const TABLE = 'product_prices';

    private const MAX_CUSTOMER_TYPE_LENGTH = 50;

    /** DECIMAL(18,2): 16 digit bulat. */
    private const DECIMAL_PRICE_PATTERN =
        '/^(?:0|[1-9]\d{0,15})(?:\.\d{1,2})?$/';

    /** DECIMAL(18,3): 15 digit bulat. */
    private const DECIMAL_QTY_PATTERN =
        '/^(?:0|[1-9]\d{0,14})(?:\.\d{1,3})?$/';

    private $db;

    private DatabaseConnect $dbGroup;

    public function __construct()
    {
        $this->dbGroup = config(DatabaseConnect::class);
        $this->db = Database::connect($this->dbGroup->con);
    }

    /**
     * Mengunci baris produk (SELECT ... FOR UPDATE) untuk menserialkan
     * perubahan harga produk yang sama. Wajib di dalam transaksi.
     */
    public function lockProductForUpdate(int $productId): void
    {
        $this->assertPositiveId($productId, 'Produk');

        if ($this->db->transDepth < 1) {
            throw new LogicException(
                'Perubahan harga harus dijalankan di dalam transaksi database.'
            );
        }

        $table = $this->db->prefixTable('products');

        try {
            $row = $this->db
                ->query(
                    "SELECT id FROM `{$table}` WHERE id = ? AND deleted_at IS NULL FOR UPDATE",
                    [$productId]
                )
                ->getRowArray();
        } catch (Throwable $e) {
            log_message('error', 'lockProductForUpdate gagal: ' . $e->getMessage());

            throw new RuntimeException(
                'Gagal mengunci produk untuk perubahan harga.',
                0,
                $e
            );
        }

        if (!$row) {
            throw DomainException::validation(
                'Produk tidak ditemukan atau sudah dihapus.'
            );
        }
    }

    /**
     * Insert harga produk.
     *
     * Generated columns dan timestamp dikendalikan repository.
     */
    public function insert(array $payload): int
    {
        $data = $this->normalizeInsertPayload($payload);

        $now = date('Y-m-d H:i:s');

        $data['created_at'] = $now;
        $data['updated_at'] = $now;

        try {
            $inserted = $this->db
                ->table(self::TABLE)
                ->insert($data);
        } catch (Throwable $e) {
            throw $this->wrapWriteException($e);
        }

        if (!$inserted) {
            $error = $this->db->error();

            if ((int) ($error['code'] ?? 0) === 1062) {
                throw $this->duplicateConflict();
            }

            log_message('error', 'Insert product_prices gagal: ' . json_encode($error));

            throw new RuntimeException('Gagal menyimpan harga produk.');
        }

        $id = (int) $this->db->insertID();

        if ($id <= 0) {
            throw new RuntimeException(
                'ID harga produk tidak berhasil diperoleh setelah insert.'
            );
        }

        return $id;
    }

    /**
     * Mengambil seluruh riwayat harga suatu produk.
     *
     * Tidak membatasi is_active maupun tanggal efektif.
     */
    public function getByProductId(int $productId): array
    {
        $this->assertPositiveId($productId, 'Produk');

        return $this->db
            ->table(self::TABLE)
            ->where('product_id', $productId)
            ->orderBy('unit_id', 'ASC')
            ->orderBy('customer_type', 'ASC')
            ->orderBy('min_qty', 'ASC')
            ->orderBy('valid_from', 'DESC')
            ->orderBy('id', 'DESC')
            ->get()
            ->getResultArray();
    }

    /**
     * Semua baris is_active = 1, termasuk versi lama yang sudah ditutup
     * (valid_to terisi) dan versi terjadwal. BUKAN "harga yang berlaku".
     *
     * Untuk sinkronisasi gunakan getOpenByProductId(); untuk harga yang
     * berlaku pada waktu tertentu gunakan resolver berbasis tanggal.
     */
    public function getActiveByProductId(int $productId): array
    {
        $this->assertPositiveId($productId, 'Produk');

        return $this->db
            ->table(self::TABLE)
            ->where('product_id', $productId)
            ->where('is_active', 1)
            ->orderBy('unit_id', 'ASC')
            ->orderBy('customer_type', 'ASC')
            ->orderBy('min_qty', 'ASC')
            ->orderBy('valid_from', 'DESC')
            ->orderBy('id', 'DESC')
            ->get()
            ->getResultArray();
    }

    /**
     * Baris terbuka: is_active = 1 AND valid_to IS NULL.
     * Termasuk harga yang sudah dijadwalkan (valid_from di masa depan).
     */
    public function getOpenByProductId(int $productId): array
    {
        $this->assertPositiveId($productId, 'Produk');

        return $this->db
            ->table(self::TABLE)
            ->where('product_id', $productId)
            ->where('is_active', 1)
            ->where('valid_to', null)
            ->orderBy('unit_id', 'ASC')
            ->orderBy('customer_type', 'ASC')
            ->orderBy('min_qty', 'ASC')
            ->orderBy('id', 'ASC')
            ->get()
            ->getResultArray();
    }

    /**
     * Mencari satu baris terbuka berdasarkan product, unit, customer_type,
     * dan min_qty. Lebih dari satu baris = data inkonsisten.
     */
    public function findOpenByKey(
        int $productId,
        int $unitId,
        ?string $customerType,
        string $minQty
    ): ?array {
        $this->assertPositiveId($productId, 'Produk');
        $this->assertPositiveId($unitId, 'Satuan');

        $minQty = $this->normalizeDecimal(
            $minQty,
            self::DECIMAL_QTY_PATTERN,
            'Minimum jumlah',
            true
        );

        $customerType = $this->normalizeCustomerType($customerType);

        $builder = $this->db
            ->table(self::TABLE)
            ->where('product_id', $productId)
            ->where('unit_id', $unitId)
            ->where('min_qty', $minQty)
            ->where('is_active', 1)
            ->where('valid_to', null);

        if ($customerType === null) {
            $builder->where('customer_type', null);
        } else {
            $builder->where('customer_type', $customerType);
        }

        $rows = $builder
            ->orderBy('valid_from', 'DESC')
            ->orderBy('id', 'DESC')
            ->limit(2)
            ->get()
            ->getResultArray();

        if (count($rows) > 1) {
            throw new RuntimeException(
                'Ditemukan lebih dari satu harga terbuka untuk kombinasi produk, satuan, jenis pelanggan, dan minimum jumlah yang sama.'
            );
        }

        return $rows[0] ?? null;
    }

    /**
     * @deprecated Gunakan findOpenByKey(). Alias dipertahankan agar
     *             pemanggil lama tidak rusak; semantiknya kini "baris terbuka".
     */
    public function findActiveByKey(
        int $productId,
        int $unitId,
        ?string $customerType,
        string $minQty
    ): ?array {
        return $this->findOpenByKey(
            $productId,
            $unitId,
            $customerType,
            $minQty
        );
    }

    /**
     * Harga yang berlaku pada waktu $at untuk jumlah $quantity.
     * Lihat ProductPriceResolver untuk aturan pemilihan.
     */
    public function findEffective(
        int $productId,
        int $unitId,
        string $quantity,
        ?string $customerType,
        string $at
    ): ?array {
        $this->assertPositiveId($productId, 'Produk');
        $this->assertPositiveId($unitId, 'Satuan');

        $quantity = $this->normalizeDecimal(
            $quantity,
            self::DECIMAL_QTY_PATTERN,
            'Jumlah',
            true
        );

        $at = $this->normalizeDateTime($at, 'Waktu harga');
        $customerType = $this->normalizeCustomerType($customerType);

        $builder = $this->db
            ->table(self::TABLE)
            ->where('product_id', $productId)
            ->where('unit_id', $unitId)
            ->where('is_active', 1)
            ->where('valid_from <=', $at)
            ->groupStart()
                ->where('valid_to', null)
                ->orWhere('valid_to >', $at)
            ->groupEnd()
            ->where('min_qty <=', $quantity);

        if ($customerType === null) {
            $builder->where('customer_key', self::GENERAL_KEY);
        } else {
            $builder->whereIn('customer_key', [$customerType, self::GENERAL_KEY]);
        }

        $row = $builder
            ->orderBy("(customer_key = '" . self::GENERAL_KEY . "')", 'ASC', false)
            ->orderBy('min_qty', 'DESC')
            ->orderBy('valid_from', 'DESC')
            ->orderBy('id', 'DESC')
            ->limit(1)
            ->get()
            ->getRowArray();

        return $row ?: null;
    }

    /**
     * Menutup periode harga: hanya mengisi valid_to.
     * is_active TIDAK diubah, sehingga penggantian harga terjadwal tidak
     * membuat celah tanpa harga sebelum tanggal berlaku harga baru.
     *
     * @return bool false bila baris tidak ada; true bila berhasil ditutup
     *              atau sudah tertutup sebelumnya.
     */
    public function closeById(int $id, string $validTo): bool
    {
        $this->assertPositiveId($id, 'Harga produk');

        $validTo = $this->normalizeDateTime(
            $validTo,
            'Tanggal akhir harga'
        );

        $row = $this->db
            ->table(self::TABLE)
            ->select('id, valid_from, valid_to')
            ->where('id', $id)
            ->get()
            ->getRowArray();

        if (!$row) {
            return false;
        }

        if ($row['valid_to'] !== null) {
            return true; // sudah tertutup
        }

        $validFrom = (string) $row['valid_from'];

        if ($validTo < $validFrom) {
            throw DomainException::validation(
                'Tanggal akhir harga tidak boleh mendahului tanggal mulai.'
            );
        }

        try {
            $updated = $this->db
                ->table(self::TABLE)
                ->where('id', $id)
                ->where('valid_to', null)
                ->where('valid_from', $validFrom)
                ->update([
                    'valid_to'   => $validTo,
                    'updated_at' => date('Y-m-d H:i:s'),
                ]);
        } catch (Throwable $e) {
            throw $this->wrapWriteException($e);
        }

        if (!$updated) {
            log_message('error', 'closeById gagal: ' . json_encode($this->db->error()));

            throw new RuntimeException(
                'Gagal menjalankan pembaruan periode harga produk.'
            );
        }

        if ($this->db->affectedRows() > 0) {
            return true;
        }

        $current = $this->db
            ->table(self::TABLE)
            ->select('valid_to')
            ->where('id', $id)
            ->get()
            ->getRowArray();

        if ($current && $current['valid_to'] !== null) {
            return true;
        }

        throw new RuntimeException(
            'Harga produk tidak berhasil ditutup karena terjadi perubahan bersamaan.'
        );
    }

    /**
     * Menutup satu baris sejak sekarang (atau sejak valid_from bila
     * baris itu terjadwal di masa depan, sehingga jadwalnya batal).
     */
    public function closeNow(array $row): bool
    {
        $validFrom = $this->normalizeDateTime(
            $row['valid_from'] ?? null,
            'Tanggal mulai harga'
        );

        $now = date('Y-m-d H:i:s');

        return $this->closeById(
            (int) ($row['id'] ?? 0),
            $now > $validFrom ? $now : $validFrom
        );
    }

    /**
     * Menutup baris terbuka berdasarkan kombinasi key.
     */
    public function deactivateByKey(
        int $productId,
        int $unitId,
        ?string $customerType,
        string $minQty
    ): bool {
        $row = $this->findOpenByKey(
            $productId,
            $unitId,
            $customerType,
            $minQty
        );

        if ($row === null) {
            return true;
        }

        return $this->closeNow($row);
    }

    /**
     * Normalisasi dan validasi payload insert.
     */
    private function normalizeInsertPayload(array $payload): array
    {
        $allowedFields = [
            'product_id',
            'unit_id',
            'customer_type',
            'min_qty',
            'price',
            'valid_from',
            'valid_to',
            'is_active',
        ];

        $unknownFields = array_diff(
            array_keys($payload),
            $allowedFields
        );

        if ($unknownFields !== []) {
            throw new LogicException(
                'Payload harga produk mengandung field yang tidak diizinkan: '
                . implode(', ', $unknownFields)
            );
        }

        foreach (
            [
                'product_id',
                'unit_id',
                'min_qty',
                'price',
                'valid_from',
                'is_active',
            ] as $required
        ) {
            if (!array_key_exists($required, $payload)) {
                throw new LogicException(
                    "Field {$required} wajib diisi."
                );
            }
        }

        $productId = filter_var(
            $payload['product_id'],
            FILTER_VALIDATE_INT
        );

        $unitId = filter_var(
            $payload['unit_id'],
            FILTER_VALIDATE_INT
        );

        if ($productId === false || $productId <= 0) {
            throw DomainException::validation('ID produk tidak valid.');
        }

        if ($unitId === false || $unitId <= 0) {
            throw DomainException::validation('ID satuan tidak valid.');
        }

        $minQty = $this->normalizeDecimal(
            $payload['min_qty'],
            self::DECIMAL_QTY_PATTERN,
            'Minimum jumlah',
            true
        );

        $price = $this->normalizeDecimal(
            $payload['price'],
            self::DECIMAL_PRICE_PATTERN,
            'Harga produk',
            false
        );

        $validFrom = $this->normalizeDateTime(
            $payload['valid_from'],
            'Tanggal mulai harga'
        );

        $validTo = null;

        if (
            array_key_exists('valid_to', $payload)
            && $payload['valid_to'] !== null
            && $payload['valid_to'] !== ''
        ) {
            $validTo = $this->normalizeDateTime(
                $payload['valid_to'],
                'Tanggal akhir harga'
            );

            if ($validTo < $validFrom) {
                throw DomainException::validation(
                    'Tanggal akhir harga tidak boleh mendahului tanggal mulai.'
                );
            }
        }

        $isActive = $this->normalizeFlag(
            $payload['is_active'],
            'Status aktif harga'
        );

        return [
            'product_id'    => (int) $productId,
            'unit_id'       => (int) $unitId,
            'customer_type' => $this->normalizeCustomerType(
                $payload['customer_type'] ?? null
            ),
            'min_qty'       => $minQty,
            'price'         => $price,
            'valid_from'    => $validFrom,
            'valid_to'      => $validTo,
            'is_active'     => $isActive,
        ];
    }

    /**
     * Validasi angka DECIMAL tanpa float.
     */
    private function normalizeDecimal(
        mixed $value,
        string $pattern,
        string $field,
        bool $mustBePositive
    ): string {
        if (
            !is_string($value)
            && !is_int($value)
            && !is_float($value)
        ) {
            throw DomainException::validation(
                "{$field} harus berupa angka."
            );
        }

        if (is_float($value) && !is_finite($value)) {
            throw DomainException::validation(
                "{$field} tidak valid."
            );
        }

        $value = trim((string) $value);

        if (!preg_match($pattern, $value)) {
            throw DomainException::validation(
                "{$field} memiliki format atau presisi yang tidak valid."
            );
        }

        if ($mustBePositive && preg_match('/^0+(?:\.0+)?$/', $value)) {
            throw DomainException::validation(
                "{$field} harus lebih besar dari nol."
            );
        }

        return $value;
    }

    /**
     * Normalisasi jenis pelanggan.
     */
    private function normalizeCustomerType(
        ?string $customerType
    ): ?string {
        if ($customerType === null) {
            return null;
        }

        $customerType = trim($customerType);

        if ($customerType === '') {
            return null;
        }

        if (mb_strlen($customerType) > self::MAX_CUSTOMER_TYPE_LENGTH) {
            throw DomainException::validation(
                'Jenis pelanggan melebihi batas 50 karakter.'
            );
        }

        if (strcasecmp($customerType, self::GENERAL_KEY) === 0) {
            throw DomainException::validation(
                'Jenis pelanggan __GENERAL__ merupakan nilai khusus dan tidak boleh digunakan.'
            );
        }

        return $customerType;
    }

    /**
     * Hanya menerima flag 0 atau 1.
     */
    private function normalizeFlag(
        mixed $value,
        string $field
    ): int {
        if ($value === 1 || $value === '1' || $value === true) {
            return 1;
        }

        if ($value === 0 || $value === '0' || $value === false) {
            return 0;
        }

        throw DomainException::validation(
            "{$field} hanya boleh bernilai 0 atau 1."
        );
    }

    /**
     * Memvalidasi format DATETIME database secara ketat.
     */
    private function normalizeDateTime(
        mixed $value,
        string $field
    ): string {
        if (!is_string($value) || trim($value) === '') {
            throw DomainException::validation(
                "{$field} wajib menggunakan format Y-m-d H:i:s."
            );
        }

        $value = trim($value);

        $date = DateTimeImmutable::createFromFormat(
            '!Y-m-d H:i:s',
            $value,
            new DateTimeZone(date_default_timezone_get())
        );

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
            || $date->format('Y-m-d H:i:s') !== $value
        ) {
            throw DomainException::validation(
                "{$field} tidak valid. Gunakan format Y-m-d H:i:s."
            );
        }

        return $value;
    }

    private function assertPositiveId(int $id, string $field): void
    {
        if ($id <= 0) {
            throw DomainException::validation(
                "ID {$field} tidak valid."
            );
        }
    }

    /**
     * Ubah error DB menjadi exception aman: tanpa SQL, tanpa nama tabel.
     */
    private function wrapWriteException(Throwable $e): Throwable
    {
        if ($e instanceof DomainException) {
            return $e;
        }

        if ($this->isDuplicateKey($e)) {
            return $this->duplicateConflict();
        }

        log_message('error', 'Operasi product_prices gagal: ' . $e->getMessage());

        return new RuntimeException(
            'Terjadi kesalahan saat menyimpan harga produk.',
            0,
            $e
        );
    }

    private function duplicateConflict(): Throwable
    {
        return DomainException::validation(
            'Harga untuk kombinasi ini baru saja diubah oleh proses lain. Muat ulang data lalu coba lagi.'
        );
    }

    private function isDuplicateKey(Throwable $e): bool
    {
        for ($t = $e; $t !== null; $t = $t->getPrevious()) {
            if (
                (int) $t->getCode() === 1062
                || stripos($t->getMessage(), 'Duplicate entry') !== false
            ) {
                return true;
            }
        }

        return false;
    }
}
