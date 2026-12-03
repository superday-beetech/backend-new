<?php

declare(strict_types=1);

namespace App\Database\Seeds;

use CodeIgniter\Database\Seeder;
use RuntimeException;

/**
 * Minimal tenant bootstrap required by the legacy Core tenant-boundary
 * migration. It contains no user accounts or memberships.
 *
 * Values are taken from the cakra schema snapshot. Existing rows are never
 * overwritten; conflicting IDs fail loudly.
 */
class CoreBootstrapSeeder extends Seeder
{
    protected $DBGroup = 'default';

    public function run(): void
    {
        $this->insertIfMissing('core_organizations', 1, [
            'id' => 1,
            'code' => 'M001',
            'slug' => 'cakra_nata',
            'name' => 'Cakra Nata',
            'legal_name' => 'ACN',
            'organization_type' => 'foundation',
            'status' => 'active',
            'timezone' => 'Asia/Jakarta',
            'currency' => 'IDR',
        ], ['code' => 'M001', 'slug' => 'cakra_nata']);

        $this->insertIfMissing('core_organizations', 2, [
            'id' => 2,
            'code' => 'CNA',
            'slug' => 'cakra-nata-group',
            'name' => 'Cakra Nata Group',
            'legal_name' => 'Cakra Nata Groups',
            'organization_type' => 'government',
            'status' => 'active',
            'timezone' => 'Asia/Jakarta',
            'currency' => 'IDR',
            'created_at' => '2026-11-07 05:57:48',
            'updated_at' => '2026-11-07 06:16:00',
        ], ['code' => 'CNA', 'slug' => 'cakra-nata-group']);

        $units = [
            [
                'id' => 1,
                'organization_id' => 1,
                'parent_id' => null,
                'code' => '001',
                'name' => 'Kepala',
                'unit_type' => 'department',
                'status' => 'active',
            ],
            [
                'id' => 2,
                'organization_id' => 1,
                'parent_id' => null,
                'code' => 'HO',
                'name' => 'Manager',
                'unit_type' => 'division',
                'status' => 'active',
                'created_at' => '2026-11-07 07:38:50',
                'updated_at' => '2026-11-07 07:38:50',
            ],
            [
                'id' => 3,
                'organization_id' => 2,
                'parent_id' => null,
                'code' => 'CAB-MAJ',
                'name' => 'Kepala',
                'unit_type' => 'branch',
                'status' => 'active',
                'created_at' => '2026-11-07 07:49:37',
                'updated_at' => '2026-11-07 07:49:37',
            ],
        ];

        foreach ($units as $unit) {
            $this->insertIfMissing(
                'core_organization_units',
                (int) $unit['id'],
                $unit,
                [
                    'organization_id' => $unit['organization_id'],
                    'code' => $unit['code'],
                    'name' => $unit['name'],
                ]
            );
        }
    }

    /**
     * @param array<string, mixed> $data
     * @param array<string, mixed> $expected
     */
    private function insertIfMissing(
        string $table,
        int $id,
        array $data,
        array $expected
    ): void {
        $existing = $this->db->table($table)
            ->where('id', $id)
            ->get()
            ->getRowArray();

        if ($existing !== null) {
            foreach ($expected as $column => $value) {
                if (($existing[$column] ?? null) !== $value) {
                    throw new RuntimeException(
                        sprintf('Bootstrap conflict at %s.id=%d (%s).', $table, $id, $column)
                    );
                }
            }

            return;
        }

        $this->db->table($table)->insert($data);
    }
}
