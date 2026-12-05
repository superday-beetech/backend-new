<?php

declare(strict_types=1);

namespace Modules\Core\Database\Migrations;

use CodeIgniter\Database\Migration;
use RuntimeException;

final class HardenOrganizationSettings extends Migration
{
    public function up(): void
    {
        foreach ([
            'tbl_settings',
            'core_organizations',
            'core_organization_units',
        ] as $table) {
            if (!$this->tableExists($table)) {
                throw new RuntimeException(
                    "Tabel {$table} tidak ditemukan."
                );
            }
        }

        // Global settings tidak boleh tinggal di tabel tenant.
        $this->assertNoRows(
            'SELECT COUNT(*) AS total
             FROM tbl_settings
             WHERE organization_id IS NULL',
            'Masih ada setting global. Migrasikan dahulu sebelum menjalankan migration.'
        );

        // Organisasi harus valid.
        $this->assertNoRows(
            'SELECT COUNT(*) AS total
             FROM tbl_settings s
             LEFT JOIN core_organizations o
                ON o.id = s.organization_id
             WHERE o.id IS NULL',
            'Ditemukan organization_id yang tidak memiliki organisasi.'
        );

        // Unit harus berada pada organisasi yang sama.
        $this->assertNoRows(
            'SELECT COUNT(*) AS total
             FROM tbl_settings s
             LEFT JOIN core_organization_units u
                ON u.id = s.unit_id
               AND u.organization_id = s.organization_id
             WHERE s.unit_id IS NOT NULL
               AND u.id IS NULL',
            'Ditemukan unit yang tidak sesuai dengan organisasinya.'
        );

        // Unique key lama tidak dapat menjamin keunikan NULL unit.
        $this->assertNoRows(
            'SELECT organization_id,
                    COALESCE(unit_id, 0) AS unit_scope,
                    name,
                    COUNT(*) AS total
             FROM tbl_settings
             WHERE deleted = 0
             GROUP BY organization_id, COALESCE(unit_id, 0), name
             HAVING COUNT(*) > 1',
            'Ditemukan duplikasi setting aktif pada scope yang sama.'
        );

        // Pastikan tidak ada ID negatif sebelum konversi unsigned.
        $this->assertNoRows(
            'SELECT COUNT(*) AS total
             FROM tbl_settings
             WHERE organization_id < 0 OR unit_id < 0',
            'Ditemukan ID organisasi/unit negatif.'
        );

        // Samakan tipe dengan tabel Core.
        $this->db->query(
            'ALTER TABLE tbl_settings
             MODIFY organization_id BIGINT UNSIGNED NOT NULL,
             MODIFY unit_id BIGINT UNSIGNED NULL'
        );

        // Normalisasi NULL unit menjadi 0 untuk unique constraint.
        if (!$this->columnExists('tbl_settings', 'unit_scope_id')) {
            $this->db->query(
                'ALTER TABLE tbl_settings
                 ADD COLUMN unit_scope_id BIGINT UNSIGNED
GENERATED ALWAYS AS (
    CASE
        WHEN deleted = 0 THEN IFNULL(unit_id, 0)
        ELSE NULL
    END
) STORED'
            );
        }

        $this->dropIndexIfExists(
            'tbl_settings',
            'uniq_settings_scope_name'
        );

        $this->dropIndexIfExists(
            'tbl_settings',
            'idx_settings_scope'
        );

        $this->addIndex(
            'tbl_settings',
            'uq_settings_org_unit_name',
            'UNIQUE KEY uq_settings_org_unit_name
             (organization_id, unit_scope_id, name)'
        );

        $this->addIndex(
            'tbl_settings',
            'idx_settings_org_type',
            'KEY idx_settings_org_type
             (organization_id, type, deleted)'
        );

        $this->addConstraint(
            'fk_settings_organization',
            'ALTER TABLE tbl_settings
             ADD CONSTRAINT fk_settings_organization
             FOREIGN KEY (organization_id)
             REFERENCES core_organizations (id)
             ON DELETE RESTRICT ON UPDATE CASCADE'
        );

        $this->addConstraint(
            'fk_settings_unit_organization',
            'ALTER TABLE tbl_settings
             ADD CONSTRAINT fk_settings_unit_organization
             FOREIGN KEY (organization_id, unit_id)
             REFERENCES core_organization_units (organization_id, id)
             ON DELETE RESTRICT ON UPDATE CASCADE'
        );
    }

    public function down(): void
    {
        $this->dropConstraint('fk_settings_unit_organization');
        $this->dropConstraint('fk_settings_organization');

        $this->dropIndexIfExists(
            'tbl_settings',
            'uq_settings_org_unit_name'
        );

        $this->dropIndexIfExists(
            'tbl_settings',
            'idx_settings_org_type'
        );

        if ($this->columnExists('tbl_settings', 'unit_scope_id')) {
            $this->db->query(
                'ALTER TABLE tbl_settings DROP COLUMN unit_scope_id'
            );
        }

        $this->db->query(
            'ALTER TABLE tbl_settings
             MODIFY organization_id INT NULL,
             MODIFY unit_id INT NULL'
        );
    }

    private function tableExists(string $table): bool
    {
        $row = $this->db->query(
            'SELECT COUNT(*) AS total
             FROM information_schema.TABLES
             WHERE TABLE_SCHEMA = DATABASE()
               AND TABLE_NAME = ?',
            [$table]
        )->getRowArray();

        return (int) ($row['total'] ?? 0) > 0;
    }

    private function columnExists(string $table, string $column): bool
    {
        $row = $this->db->query(
            'SELECT COUNT(*) AS total
             FROM information_schema.COLUMNS
             WHERE TABLE_SCHEMA = DATABASE()
               AND TABLE_NAME = ?
               AND COLUMN_NAME = ?',
            [$table, $column]
        )->getRowArray();

        return (int) ($row['total'] ?? 0) > 0;
    }

    private function indexExists(string $table, string $index): bool
    {
        $row = $this->db->query(
            'SELECT COUNT(*) AS total
             FROM information_schema.STATISTICS
             WHERE TABLE_SCHEMA = DATABASE()
               AND TABLE_NAME = ?
               AND INDEX_NAME = ?',
            [$table, $index]
        )->getRowArray();

        return (int) ($row['total'] ?? 0) > 0;
    }

    private function constraintExists(string $name): bool
    {
        $row = $this->db->query(
            'SELECT COUNT(*) AS total
             FROM information_schema.REFERENTIAL_CONSTRAINTS
             WHERE CONSTRAINT_SCHEMA = DATABASE()
               AND CONSTRAINT_NAME = ?',
            [$name]
        )->getRowArray();

        return (int) ($row['total'] ?? 0) > 0;
    }

    private function assertNoRows(string $sql, string $message): void
    {
        $row = $this->db->query($sql)->getRowArray();

        if ((int) ($row['total'] ?? 0) > 0) {
            throw new RuntimeException($message);
        }
    }

    private function dropIndexIfExists(
        string $table,
        string $index
    ): void {
        if ($this->indexExists($table, $index)) {
            $this->db->query(
                "ALTER TABLE {$table} DROP INDEX `{$index}`"
            );
        }
    }

    private function addIndex(
        string $table,
        string $index,
        string $definition
    ): void {
        if (!$this->indexExists($table, $index)) {
            $this->db->query(
                "ALTER TABLE `{$table}` ADD {$definition}"
            );
        }
    }

    private function addConstraint(string $name, string $sql): void
    {
        if (!$this->constraintExists($name)) {
            $this->db->query($sql);
        }
    }

    private function dropConstraint(string $name): void
    {
        if ($this->constraintExists($name)) {
            $this->db->query(
                "ALTER TABLE tbl_settings DROP FOREIGN KEY `{$name}`"
            );
        }
    }
}
