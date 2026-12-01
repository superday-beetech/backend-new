<?php

declare(strict_types=1);

namespace Modules\Master\Services;

use Config\Database;
use Modules\Core\Exceptions\DomainException;
use Modules\Master\Repositories\ProductPriceRepository;
use Modules\Master\Repositories\ProductUnitRepository;
use Throwable;

class ProductPriceService
{
    public function __construct(
        private ProductPriceRepository $prices = new ProductPriceRepository(),
        private ProductUnitRepository $units = new ProductUnitRepository()
    ) {
    }

    /**
     * Sinkronisasi seluruh harga aktif produk.
     * Payload harus lengkap; array kosong menutup seluruh harga aktif.
     * Riwayat lama tidak pernah dihapus.
     */
    public function saveMany(int $productId, array $prices): void
    {
        if ($productId <= 0) {
            throw DomainException::validation('ID produk tidak valid.');
        }

        $db = Database::connect('apps');
        $db->transBegin();

        try {
            if (!$this->prices->lockProductForUpdate($productId)) {
                throw DomainException::notFound('Produk tidak ditemukan.');
            }

            $items = $this->normalizePayload($prices);
            $keepIds = [];

            foreach ($items as $item) {
                if (!$this->units->findActiveByProductAndUnit($productId, $item['unit_id'])) {
                    throw DomainException::validation(
                        "Satuan ID {$item['unit_id']} tidak aktif pada produk ini."
                    );
                }

                $activeRows = $this->prices->findActiveRowsByKey(
                    $productId,
                    $item['unit_id'],
                    $item['customer_type'],
                    $item['min_qty']
                );

                if (count($activeRows) > 1) {
                    throw DomainException::conflict(
                        'Ditemukan lebih dari satu harga aktif untuk aturan yang sama. Perbaiki duplikasi data terlebih dahulu.'
                    );
                }

                $current = $activeRows[0] ?? null;

                if ($current !== null && $this->samePrice($current['price'], $item['price'])) {
                    $keepIds[] = (int) $current['id'];
                    continue;
                }

                $validFrom = $item['valid_from'];

                if ($current !== null) {
                    $oldValidFrom = $this->normalizeDate((string) $current['valid_from']);

                    if (!$item['valid_from_explicit'] && $validFrom <= $oldValidFrom) {
                        $validFrom = (new \DateTimeImmutable($oldValidFrom))
                            ->modify('+1 second')
                            ->format('Y-m-d H:i:s');
                    } elseif ($validFrom <= $oldValidFrom) {
                        throw DomainException::validation(
                            'Tanggal mulai harga baru harus lebih besar dari tanggal mulai harga sebelumnya.'
                        );
                    }

                    if (!$this->prices->closeById((int) $current['id'], $validFrom)) {
                        throw new \RuntimeException('Gagal menutup versi harga sebelumnya.');
                    }
                }

                $newId = $this->prices->insert([
                    'product_id' => $productId,
                    'unit_id' => $item['unit_id'],
                    'customer_type' => $item['customer_type'],
                    'min_qty' => $item['min_qty'],
                    'price' => $item['price'],
                    'valid_from' => $validFrom,
                    'valid_to' => null,
                    'is_active' => 1,
                ]);

                if ($newId <= 0) {
                    throw new \RuntimeException('Gagal menyimpan versi harga produk.');
                }

                $keepIds[] = $newId;
            }

            $now = date('Y-m-d H:i:s');

            foreach ($this->prices->getActiveByProductId($productId) as $row) {
                $id = (int) $row['id'];

                if (in_array($id, $keepIds, true)) {
                    continue;
                }

                $oldValidFrom = $this->normalizeDate((string) $row['valid_from']);
                $validTo = $now > $oldValidFrom ? $now : $oldValidFrom;

                if (!$this->prices->closeById($id, $validTo)) {
                    throw new \RuntimeException("Gagal menutup harga produk ID {$id}.");
                }
            }

            if ($db->transStatus() === false) {
                throw new \RuntimeException('Transaksi penyimpanan harga produk gagal.');
            }

            $db->transCommit();
        } catch (Throwable $e) {
            $db->transRollback();
            throw $e;
        }
    }

    /**
     * Menutup harga aktif milik satuan yang dinonaktifkan.
     */
    public function closeForUnits(int $productId, array $unitIds): void
    {
        $unitIds = array_values(array_unique(array_filter(
            array_map('intval', $unitIds),
            static fn (int $id): bool => $id > 0
        )));

        if ($productId <= 0 || $unitIds === []) {
            return;
        }

        $db = Database::connect('apps');
        $db->transBegin();

        try {
            if (!$this->prices->lockProductForUpdate($productId)) {
                throw DomainException::notFound('Produk tidak ditemukan.');
            }

            $now = date('Y-m-d H:i:s');

            foreach ($this->prices->getActiveByProductId($productId) as $row) {
                if (!in_array((int) $row['unit_id'], $unitIds, true)) {
                    continue;
                }

                $validFrom = $this->normalizeDate((string) $row['valid_from']);
                $validTo = $now > $validFrom ? $now : $validFrom;

                if (!$this->prices->closeById((int) $row['id'], $validTo)) {
                    throw new \RuntimeException('Gagal menutup harga untuk satuan nonaktif.');
                }
            }

            if ($db->transStatus() === false) {
                throw new \RuntimeException('Transaksi penutupan harga gagal.');
            }

            $db->transCommit();
        } catch (Throwable $e) {
            $db->transRollback();
            throw $e;
        }
    }

    private function normalizePayload(array $prices): array
    {
        $normalized = [];
        $seen = [];
        $now = date('Y-m-d H:i:s');

        foreach ($prices as $item) {
            if (!is_array($item)) {
                throw DomainException::validation('Format harga produk tidak valid.');
            }

            $unitId = (int) ($item['unit_id'] ?? 0);
            $rawPrice = $item['price'] ?? null;
            $rawMinQty = $item['min_qty'] ?? null;

            if (
                $unitId <= 0
                || !is_numeric($rawPrice)
                || !is_numeric($rawMinQty)
                || !is_finite((float) $rawPrice)
                || !is_finite((float) $rawMinQty)
                || (float) $rawPrice < 0
                || (float) $rawMinQty <= 0
            ) {
                throw DomainException::validation('Satuan, harga, dan minimum jumlah harus valid.');
            }

            $customerType = $item['customer_type'] ?? null;
            $customerType = $customerType !== null ? trim((string) $customerType) : '';

            if ($customerType === '') {
                $customerType = null;
            } elseif (mb_strlen($customerType) > 50 || strtoupper($customerType) === '__GENERAL__') {
                throw DomainException::validation('Tipe pelanggan tidak valid.');
            }

            $price = number_format((float) $rawPrice, 2, '.', '');
            $minQty = number_format((float) $rawMinQty, 3, '.', '');
            $key = $unitId . '|' . ($customerType ?? '__NULL__') . '|' . $minQty;

            if (isset($seen[$key])) {
                throw DomainException::validation('Payload mengandung aturan harga duplikat.');
            }

            $seen[$key] = true;
            $validFromExplicit = array_key_exists('valid_from', $item)
                && trim((string) $item['valid_from']) !== '';

            $normalized[] = [
                'unit_id' => $unitId,
                'customer_type' => $customerType,
                'min_qty' => $minQty,
                'price' => $price,
                'valid_from' => $this->normalizeDate(
                    $validFromExplicit ? (string) $item['valid_from'] : $now
                ),
                'valid_from_explicit' => $validFromExplicit,
            ];
        }

        return $normalized;
    }

    private function samePrice(string|int|float $left, string|int|float $right): bool
    {
        return number_format((float) $left, 2, '.', '')
            === number_format((float) $right, 2, '.', '');
    }

    private function normalizeDate(string $value): string
    {
        try {
            return (new \DateTimeImmutable($value))->format('Y-m-d H:i:s');
        } catch (Throwable) {
            throw DomainException::validation('Format tanggal berlaku harga tidak valid.');
        }
    }
}
