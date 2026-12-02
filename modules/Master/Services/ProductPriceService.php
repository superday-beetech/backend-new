<?php

declare(strict_types=1);

namespace Modules\Master\Services;

use DateTimeImmutable;
use Modules\Core\Exceptions\DomainException;
use Modules\Master\Repositories\ProductPriceRepository;
use Modules\Master\Repositories\ProductUnitRepository;
use RuntimeException;

class ProductPriceService
{
    private const GENERAL_KEY = ProductPriceRepository::GENERAL_KEY;

    /** Total digit DECIMAL(18,s); digit bulat = 18 - skala. */
    private const DECIMAL_PRECISION = 18;

    public function __construct(
        private ProductPriceRepository $prices = new ProductPriceRepository(),
        private ProductUnitRepository $units = new ProductUnitRepository()
    ) {
    }

    /**
     * Sinkronisasi seluruh harga aktif produk.
     *
     * Perilaku:
     * - Harga yang tidak berubah tetap menggunakan record lama.
     * - Harga yang berubah membuat record riwayat baru.
     * - Versi lama hanya ditutup lewat valid_to (is_active tidak diubah),
     *   sehingga harga terjadwal tidak membuat celah tanpa harga.
     * - $replaceAll = true (default, perilaku lama): harga terbuka yang
     *   tidak ada di payload ditutup; array kosong menutup semuanya.
     * - $replaceAll = false: hanya baris yang dikirim yang diproses.
     *
     * Transaksi menjadi tanggung jawab service pemanggil (wajib).
     * Method ini mengunci baris produk sehingga penyimpanan bersamaan
     * untuk produk yang sama berjalan berurutan.
     */
    public function saveMany(
        int $productId,
        array $prices,
        bool $replaceAll = true
    ): void {
        if ($productId <= 0) {
            throw DomainException::validation(
                'ID produk tidak valid.'
            );
        }

        $this->prices->lockProductForUpdate($productId);

        /*
         * Tahap 1:
         * Validasi seluruh payload sebelum mengubah database.
         */
        $normalized = [];

        foreach ($prices as $item) {
            if (!is_array($item)) {
                throw DomainException::validation(
                    'Format harga produk tidak valid.'
                );
            }

            $unitId = $this->normalizePositiveId(
                $item['unit_id'] ?? null,
                'Satuan'
            );

            $price = $this->normalizeDecimal(
                $item['price'] ?? null,
                2,
                'Harga',
                false
            );

            $minQty = $this->normalizeDecimal(
                $item['min_qty'] ?? '1',
                3,
                'Minimum jumlah',
                true
            );

            if (!$this->units->findActiveByProductAndUnit(
                $productId,
                $unitId
            )) {
                throw DomainException::validation(
                    "Satuan ID {$unitId} tidak aktif pada produk ini."
                );
            }

            $customerType = $this->normalizeCustomerType(
                $item['customer_type'] ?? null
            );

            /*
             * Key dibuat case-insensitive agar tidak terjadi
             * duplikasi seperti Retail dan retail pada database
             * yang menggunakan collation case-insensitive.
             *
             * Nilai customer_type asli tetap dipertahankan.
             */
            $customerKey = $customerType === null
                ? self::GENERAL_KEY
                : mb_strtolower($customerType);

            $key = json_encode(
                [
                    $unitId,
                    $customerKey,
                    $minQty,
                ],
                JSON_THROW_ON_ERROR
            );

            if (isset($normalized[$key])) {
                throw DomainException::validation(
                    'Kombinasi satuan, jenis pelanggan, dan minimum jumlah tidak boleh duplikat.'
                );
            }

            $normalized[$key] = [
                'unit_id' => $unitId,
                'customer_type' => $customerType,
                'min_qty' => $minQty,
                'price' => $price,
                'valid_from' => $this->normalizeDate(
                    $item['valid_from'] ?? date('Y-m-d H:i:s')
                ),
            ];
        }

        /*
         * Tahap 2:
         * Terapkan perubahan harga.
         *
         * Menggunakan associative set agar pengecekan keepIds
         * tidak membutuhkan in_array berulang.
         */
        $keepIds = [];

        foreach ($normalized as $item) {
            $current = $this->prices->findOpenByKey(
                $productId,
                $item['unit_id'],
                $item['customer_type'],
                $item['min_qty']
            );

            if ($current !== null) {
                $currentId = (int) $current['id'];

                $currentPrice = $this->normalizeDecimal(
                    $current['price'] ?? null,
                    2,
                    'Harga tersimpan',
                    false
                );

                /*
                 * Harga sama:
                 * Pertahankan record dan periode lama.
                 *
                 * Perubahan valid_from tanpa perubahan harga
                 * tidak membuat versi harga baru.
                 */
                if ($currentPrice === $item['price']) {
                    $keepIds[$currentId] = true;
                    continue;
                }

                $oldValidFrom = $this->normalizeDate(
                    $current['valid_from'] ?? null
                );

                if ($item['valid_from'] <= $oldValidFrom) {
                    throw DomainException::validation(
                        'Tanggal mulai harga baru harus lebih besar dari tanggal mulai harga sebelumnya (termasuk harga yang sudah dijadwalkan).'
                    );
                }

                if (!$this->prices->closeById(
                    $currentId,
                    $item['valid_from']
                )) {
                    throw new RuntimeException(
                        'Gagal menutup periode harga sebelumnya.'
                    );
                }
            }

            $newId = $this->prices->insert([
                'product_id' => $productId,
                'unit_id' => $item['unit_id'],
                'customer_type' => $item['customer_type'],
                'min_qty' => $item['min_qty'],
                'price' => $item['price'],
                'valid_from' => $item['valid_from'],
                'valid_to' => null,
                'is_active' => 1,
            ]);

            if ($newId <= 0) {
                throw new RuntimeException(
                    'Gagal menyimpan versi harga produk.'
                );
            }

            $keepIds[$newId] = true;
        }

        /*
         * Tahap 3:
         * Tutup harga terbuka yang tidak termasuk payload terbaru.
         */
        if (!$replaceAll) {
            return;
        }

        foreach (
            $this->prices->getOpenByProductId($productId) as $row
        ) {
            $id = (int) $row['id'];

            if (isset($keepIds[$id])) {
                continue;
            }

            log_message(
                'notice',
                "Harga ID {$id} produk {$productId} ditutup karena tidak ada di payload (replace_all)."
            );

            if (!$this->prices->closeNow($row)) {
                throw new RuntimeException(
                    "Gagal menutup harga produk dengan ID {$id}."
                );
            }
        }
    }

    /**
     * Menutup seluruh harga aktif untuk satuan yang dinonaktifkan.
     *
     * Riwayat harga tetap disimpan.
     */
    public function closeForUnits(
        int $productId,
        array $unitIds
    ): void {
        if ($productId <= 0) {
            throw DomainException::validation(
                'ID produk tidak valid.'
            );
        }

        $normalizedIds = [];

        foreach ($unitIds as $unitId) {
            $id = $this->normalizePositiveId(
                $unitId,
                'Satuan'
            );

            $normalizedIds[$id] = true;
        }

        if ($normalizedIds === []) {
            return;
        }

        $this->prices->lockProductForUpdate($productId);

        foreach (
            $this->prices->getOpenByProductId($productId) as $row
        ) {
            if (!isset($normalizedIds[(int) $row['unit_id']])) {
                continue;
            }

            if (!$this->prices->closeNow($row)) {
                throw new RuntimeException(
                    'Gagal menutup harga untuk satuan yang dinonaktifkan.'
                );
            }
        }
    }

    /**
     * Validasi ID positif tanpa casting longgar.
     */
    private function normalizePositiveId(
        mixed $value,
        string $field
    ): int {
        if (
            !is_int($value)
            && !(
                is_string($value)
                && preg_match('/^[1-9]\d*$/', $value)
            )
        ) {
            throw DomainException::validation(
                "ID {$field} tidak valid."
            );
        }

        $id = filter_var(
            $value,
            FILTER_VALIDATE_INT,
            [
                'options' => [
                    'min_range' => 1,
                ],
            ]
        );

        if ($id === false) {
            throw DomainException::validation(
                "ID {$field} tidak valid."
            );
        }

        return (int) $id;
    }

    /**
     * Normalisasi jenis pelanggan.
     */
    private function normalizeCustomerType(mixed $value): ?string
    {
        if ($value === null) {
            return null;
        }

        if (!is_string($value) && !is_int($value)) {
            throw DomainException::validation(
                'Jenis pelanggan tidak valid.'
            );
        }

        $value = trim((string) $value);

        if ($value === '') {
            return null;
        }

        if (mb_strlen($value) > 50) {
            throw DomainException::validation(
                'Jenis pelanggan maksimal 50 karakter.'
            );
        }

        if (strcasecmp($value, self::GENERAL_KEY) === 0) {
            throw DomainException::validation(
                'Jenis pelanggan tersebut merupakan kode internal harga umum.'
            );
        }

        return $value;
    }

    /**
     * Normalisasi DECIMAL tanpa operasi aritmetika float.
     *
     * DECIMAL(18,2): harga
     * DECIMAL(18,3): minimum jumlah
     */
    private function normalizeDecimal(
        mixed $value,
        int $scale,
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

        if (
            $value === ''
            || !preg_match('/^\d+(?:\.\d+)?$/', $value)
        ) {
            throw DomainException::validation(
                "{$field} memiliki format angka yang tidak valid."
            );
        }

        [$integer, $fraction] = array_pad(
            explode('.', $value, 2),
            2,
            ''
        );

        /*
         * Nol di belakang desimal tidak menambah presisi.
         * Contoh: 1.2300 tetap valid untuk DECIMAL(18,2).
         */
        $fraction = rtrim($fraction, '0');

        if (strlen($fraction) > $scale) {
            throw DomainException::validation(
                "{$field} maksimal memiliki {$scale} angka desimal."
            );
        }

        $integer = ltrim($integer, '0');
        $integer = $integer === '' ? '0' : $integer;

        if (strlen($integer) > self::DECIMAL_PRECISION - $scale) {
            throw DomainException::validation(
                "{$field} melebihi batas DECIMAL(18,{$scale})."
            );
        }

        $normalized = $integer . '.'
            . str_pad($fraction, $scale, '0');

        if ($mustBePositive && !preg_match('/[1-9]/', $normalized)) {
            throw DomainException::validation(
                "{$field} harus lebih besar dari nol."
            );
        }

        return $normalized;
    }

    /**
     * Validasi tanggal DATETIME secara ketat.
     */
    private function normalizeDate(mixed $value): string
    {
        $format = 'Y-m-d H:i:s';

        if (!is_string($value) || trim($value) === '') {
            throw DomainException::validation(
                'Format tanggal berlaku harga harus Y-m-d H:i:s.'
            );
        }

        $value = trim($value);

        $date = DateTimeImmutable::createFromFormat(
            '!' . $format,
            $value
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
            || $date->format($format) !== $value
        ) {
            throw DomainException::validation(
                'Format tanggal berlaku harga harus Y-m-d H:i:s.'
            );
        }

        return $date->format($format);
    }
}
