<?php

declare(strict_types=1);

namespace Modules\Master\Repositories;

use Config\Database;
use RuntimeException;

class ProductUnitRepository
{
    private $db;

    public function __construct()
    {
        $this->db = Database::connect('apps');
    }

    public function findByProductAndUnit(int $productId, int $unitId): ?array
    {
        return $this->db->table('product_units')
            ->where('product_id', $productId)
            ->where('unit_id', $unitId)
            ->get()
            ->getRowArray();
    }

    public function findActiveByProductAndUnit(int $productId, int $unitId): ?array
    {
        return $this->db->table('product_units')
            ->where('product_id', $productId)
            ->where('unit_id', $unitId)
            ->where('is_active', 1)
            ->get()
            ->getRowArray();
    }

    /**
     * Kompatibilitas lama. Jangan digunakan untuk migrasi satuan dasar.
     */
    public function resetBaseFlag(int $productId): void
    {
        $this->db->table('product_units')
            ->where('product_id', $productId)
            ->where('is_base', 1)
            ->update([
                'is_base' => 0,
                'updated_at' => date('Y-m-d H:i:s'),
            ]);
    }

    public function upsert(int $productId, int $unitId, array $payload): void
    {
        if ($productId <= 0 || $unitId <= 0) {
            throw new RuntimeException('Produk atau satuan tidak valid.');
        }

        $existing = $this->findByProductAndUnit($productId, $unitId);
        $now = date('Y-m-d H:i:s');

        unset($payload['id']);
        $payload['product_id'] = $productId;
        $payload['unit_id'] = $unitId;
        $payload['updated_at'] = $now;

        if ($existing) {
            unset($payload['created_at']);

            if (!$this->db->table('product_units')
                ->where('id', (int) $existing['id'])
                ->update($payload)
            ) {
                throw new RuntimeException('Gagal memperbarui satuan produk.');
            }

            return;
        }

        $payload['created_at'] = $payload['created_at'] ?? $now;

        if (!$this->db->table('product_units')->insert($payload)) {
            throw new RuntimeException('Gagal menambahkan satuan produk.');
        }
    }

    /**
     * Menonaktifkan satuan tambahan yang tidak dikirim.
     * Satuan dasar selalu dilindungi.
     */
    public function deactivateExcept(int $productId, array $keepUnitIds = []): bool
    {
        $keepUnitIds = array_values(array_unique(array_filter(
            array_map('intval', $keepUnitIds),
            static fn (int $id): bool => $id > 0
        )));

        $builder = $this->db->table('product_units')
            ->where('product_id', $productId)
            ->where('is_base', 0)
            ->where('is_active', 1);

        if ($keepUnitIds !== []) {
            $builder->whereNotIn('unit_id', $keepUnitIds);
        }

        return (bool) $builder->update([
            'is_active' => 0,
            'updated_at' => date('Y-m-d H:i:s'),
        ]);
    }

    public function getByProductId(int $productId): array
    {
        return $this->db->table('product_units pu')
            ->select('pu.*, u.name AS unit_name, u.abbreviation AS unit_abbreviation')
            ->join('units u', 'u.id = pu.unit_id', 'left')
            ->where('pu.product_id', $productId)
            ->orderBy('pu.is_base', 'DESC')
            ->orderBy('pu.sort_order', 'ASC')
            ->get()
            ->getResultArray();
    }

    public function getPurchaseUnits(int $productId): array
    {
        return $this->db->table('product_units pu')
            ->select('pu.*, u.name AS unit_name, u.abbreviation AS unit_abbreviation')
            ->join('units u', 'u.id = pu.unit_id', 'left')
            ->where('pu.product_id', $productId)
            ->where('pu.is_purchase_unit', 1)
            ->where('pu.is_active', 1)
            ->orderBy('pu.is_base', 'DESC')
            ->orderBy('pu.sort_order', 'ASC')
            ->get()
            ->getResultArray();
    }

    public function getSaleUnits(int $productId): array
    {
        return $this->db->table('product_units pu')
            ->select('pu.*, u.name AS unit_name, u.abbreviation AS unit_abbreviation')
            ->join('units u', 'u.id = pu.unit_id', 'left')
            ->where('pu.product_id', $productId)
            ->where('pu.is_sale_unit', 1)
            ->where('pu.is_active', 1)
            ->orderBy('pu.is_base', 'DESC')
            ->orderBy('pu.sort_order', 'ASC')
            ->get()
            ->getResultArray();
    }
}
