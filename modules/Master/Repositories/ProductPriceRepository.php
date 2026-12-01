<?php

declare(strict_types=1);

namespace Modules\Master\Repositories;

use Config\Database;
use RuntimeException;

class ProductPriceRepository
{
    private $db;

    public function __construct()
    {
        $this->db = Database::connect('apps');
    }

    /**
     * Kunci baris produk untuk serialisasi perubahan harga.
     * Pemanggil harus berada di dalam transaksi.
     */
    public function lockProductForUpdate(int $productId): bool
    {
        return $this->db->query(
            'SELECT id FROM products WHERE id = ? FOR UPDATE',
            [$productId]
        )->getRowArray() !== null;
    }

    public function insert(array $payload): int
    {
        $now = date('Y-m-d H:i:s');
        $payload['created_at'] = $payload['created_at'] ?? $now;
        $payload['updated_at'] = $now;

        if (!$this->db->table('product_prices')->insert($payload)) {
            throw new RuntimeException('Gagal memasukkan data harga produk.');
        }

        return (int) $this->db->insertID();
    }

    public function getByProductId(int $productId): array
    {
        return $this->db->table('product_prices')
            ->where('product_id', $productId)
            ->orderBy('unit_id', 'ASC')
            ->orderBy('customer_key', 'ASC')
            ->orderBy('min_qty', 'ASC')
            ->orderBy('valid_from', 'DESC')
            ->get()
            ->getResultArray();
    }

    public function getActiveByProductId(int $productId): array
    {
        return $this->db->table('product_prices')
            ->where('product_id', $productId)
            ->where('is_active', 1)
            ->orderBy('unit_id', 'ASC')
            ->orderBy('customer_key', 'ASC')
            ->orderBy('min_qty', 'ASC')
            ->orderBy('valid_from', 'DESC')
            ->get()
            ->getResultArray();
    }

    public function findActiveRowsByKey(
        int $productId,
        int $unitId,
        ?string $customerType,
        string|float $minQty
    ): array {
        $builder = $this->db->table('product_prices')
            ->where('product_id', $productId)
            ->where('unit_id', $unitId)
            ->where('min_qty', $minQty)
            ->where('is_active', 1);

        if ($customerType === null || $customerType === '') {
            $builder->where('customer_type', null);
        } else {
            $builder->where('customer_type', $customerType);
        }

        return $builder->orderBy('valid_from', 'DESC')
            ->get()
            ->getResultArray();
    }

    public function findActiveByKey(
        int $productId,
        int $unitId,
        ?string $customerType,
        float $minQty
    ): ?array {
        $rows = $this->findActiveRowsByKey(
            $productId,
            $unitId,
            $customerType,
            number_format($minQty, 3, '.', '')
        );

        return $rows[0] ?? null;
    }

    public function closeById(int $id, string $validTo): bool
    {
        return (bool) $this->db->table('product_prices')
            ->where('id', $id)
            ->where('is_active', 1)
            ->update([
                'is_active' => 0,
                'valid_to' => $validTo,
                'updated_at' => date('Y-m-d H:i:s'),
            ]);
    }

    /**
     * Kompatibilitas untuk pemanggil lama.
     */
    public function deactivateByKey(
        int $productId,
        int $unitId,
        ?string $customerType,
        float $minQty
    ): bool {
        $rows = $this->findActiveRowsByKey(
            $productId,
            $unitId,
            $customerType,
            number_format($minQty, 3, '.', '')
        );

        if ($rows === []) {
            return true;
        }

        if (count($rows) > 1) {
            throw new RuntimeException(
                'Terdapat lebih dari satu harga aktif untuk aturan yang sama.'
            );
        }

        $now = date('Y-m-d H:i:s');
        $validFrom = (string) $rows[0]['valid_from'];

        return $this->closeById(
            (int) $rows[0]['id'],
            $now > $validFrom ? $now : $validFrom
        );
    }
}
