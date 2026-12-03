<?php

declare(strict_types=1);

namespace Modules\Core\Database\Migrations;

use CodeIgniter\Database\BaseConnection;
use CodeIgniter\Database\Migration;
use Config\Database;
use RuntimeException;

/**
 * Backfill tenant ownership for the historical cakra_apps dataset.
 *
 * Core identity data stays in cakra; ERP data stays in cakra_apps.
 * Historical ownership was confirmed as organization 2 / unit 3.
 * This migration is additive and intentionally non-destructive on rollback.
 */
final class EnforceTenantDataBoundaries extends Migration
{
    private const ORGANIZATION_ID = 2;
    private const ORGANIZATION_UNIT_ID = 3;

    private const UNIT_SCOPED_TABLES = [
        'sales',
        'cash_transactions',
        'customer_payments',
        'product_batches',
        'stock_movements',
        'sales_number_reservations',
        'sale_sync_requests',
        'expenses',
        'purchase_orders',
        'goods_receipts',
        'purchase_returns',
        'distribution_orders',
        'deliveries',
        'sales_returns',
        'stock_opnames',
        'supplier_payments',
        'prescriptions',
    ];

    // Product, supplier, doctor, price, and print-template ownership is
    // intentionally not backfilled here. Those master-data sharing rules
    // require a separate policy decision. Product recalls are operational
    // records and belong to the confirmed organization.
    private const ORGANIZATION_SCOPED_TABLES = [
        'product_recalls',
    ];

    public function up(): void
    {
        $this->assertCoreTenantExists();
        $this->preflightMembershipDefaults();
        $apps = Database::connect('apps');

        // Preflight every target table and all pre-existing ownership values
        // before changing any schema, avoiding a half-applied migration when
        // a historical row contradicts the confirmed mapping.
        foreach (self::UNIT_SCOPED_TABLES as $table) {
            $this->assertAppsTableExists($apps, $table);
            $this->assertExistingTenantValue($apps, $table, 'organization_id', self::ORGANIZATION_ID);
            $this->assertExistingTenantValue($apps, $table, 'organization_unit_id', self::ORGANIZATION_UNIT_ID);
        }
        foreach (self::ORGANIZATION_SCOPED_TABLES as $table) {
            $this->assertAppsTableExists($apps, $table);
            $this->assertExistingTenantValue($apps, $table, 'organization_id', self::ORGANIZATION_ID);
        }

        foreach (self::UNIT_SCOPED_TABLES as $table) {
            $this->assertAppsTableExists($apps, $table);
            $this->ensureTenantColumn($apps, $table, 'organization_id');
            $this->ensureTenantColumn($apps, $table, 'organization_unit_id');

            $this->backfillTenantColumn($apps, $table, 'organization_id', self::ORGANIZATION_ID);
            $this->backfillTenantColumn($apps, $table, 'organization_unit_id', self::ORGANIZATION_UNIT_ID);

            $this->assertTenantColumnValue($apps, $table, 'organization_id', self::ORGANIZATION_ID);
            $this->assertTenantColumnValue($apps, $table, 'organization_unit_id', self::ORGANIZATION_UNIT_ID);

            $this->makeTenantColumnNotNull($apps, $table, 'organization_id');
            $this->makeTenantColumnNotNull($apps, $table, 'organization_unit_id');

            $index = 'idx_' . $table . '_tenant_unit';
            $this->ensureIndex(
                $apps,
                $table,
                $index,
                'ALTER TABLE ' . $table . ' ADD INDEX ' . $index . ' (organization_id, organization_unit_id)'
            );
        }

        foreach (self::ORGANIZATION_SCOPED_TABLES as $table) {
            $this->assertAppsTableExists($apps, $table);
            $this->ensureTenantColumn($apps, $table, 'organization_id');
            $this->backfillTenantColumn($apps, $table, 'organization_id', self::ORGANIZATION_ID);
            $this->assertTenantColumnValue($apps, $table, 'organization_id', self::ORGANIZATION_ID);
            $this->makeTenantColumnNotNull($apps, $table, 'organization_id');

            $index = 'idx_' . $table . '_organization';
            $this->ensureIndex(
                $apps,
                $table,
                $index,
                'ALTER TABLE ' . $table . ' ADD INDEX ' . $index . ' (organization_id)'
            );
        }

        // customers.organization_id remains nullable: NULL means shared/global.
        // Inactive memberships must never remain the user's default context.
        $this->db->query(
            "UPDATE core_organization_memberships
             SET is_default = 0
             WHERE status <> 'active' AND is_default = 1"
        );
        $this->db->query(
            "UPDATE core_organization_membership_units mu
             INNER JOIN core_organization_memberships m
                ON m.id = mu.membership_id
               AND m.organization_id = mu.organization_id
             SET mu.is_default = 0
             WHERE m.status <> 'active' AND mu.is_default = 1"
        );
        $this->enforceSingleDefaultMembership();
        $this->enforceSingleDefaultUnitPerMembership();
    }

    private function preflightMembershipDefaults(): void
    {
        $duplicateMembership = $this->db->query(
            'SELECT user_id FROM core_organization_memberships
             WHERE is_default = 1 AND status = ?
             GROUP BY user_id HAVING COUNT(*) > 1 LIMIT 1',
            ['active']
        )->getRowArray();

        if ($duplicateMembership !== null) {
            throw new RuntimeException(
                'Membership migration preflight failed: a user has more than one default organization.'
            );
        }

        $duplicateUnit = $this->db->query(
            'SELECT mu.membership_id
             FROM core_organization_membership_units mu
             INNER JOIN core_organization_memberships m
                ON m.id = mu.membership_id
               AND m.organization_id = mu.organization_id
             WHERE mu.is_default = 1
               AND m.status = ?
             GROUP BY mu.membership_id HAVING COUNT(*) > 1 LIMIT 1',
            ['active']
        )->getRowArray();

        if ($duplicateUnit !== null) {
            throw new RuntimeException(
                'Membership migration preflight failed: a membership has more than one default unit.'
            );
        }

        $this->assertGeneratedColumnIfPresent(
            'core_organization_memberships',
            'default_user_id',
            'ifis_default=1,user_id,null'
        );
        $this->assertGeneratedColumnIfPresent(
            'core_organization_membership_units',
            'default_membership_id',
            'ifis_default=1,membership_id,null'
        );
    }

    private function assertGeneratedColumnIfPresent(
        string $table,
        string $column,
        string $expectedExpression
    ): void {
        if (! $this->fieldExists($table, $column)) {
            return;
        }

        $row = $this->db->query(
            'SELECT GENERATION_EXPRESSION
             FROM information_schema.COLUMNS
             WHERE TABLE_SCHEMA = DATABASE()
               AND TABLE_NAME = ?
               AND COLUMN_NAME = ?',
            [$table, $column]
        )->getRowArray();

        $expression = strtolower((string) ($row['GENERATION_EXPRESSION'] ?? ''));
        $normalized = preg_replace('/[\s\x60()]/', '', $expression);

        if (
            !is_string($normalized)
            || !str_contains($normalized, $expectedExpression)
        ) {
            throw new RuntimeException(
                'Membership migration preflight failed: ' . $table . '.' . $column
                . ' is not the expected generated column.'
            );
        }
    }

    private function assertCoreTenantExists(): void
    {
        $organization = $this->db->table('core_organizations')
            ->where('id', self::ORGANIZATION_ID)
            ->where('status', 'active')
            ->where('deleted_at', null)
            ->get()->getRowArray();

        if ($organization === null) {
            throw new RuntimeException('Tenant migration aborted: organization ID 2 does not exist in cakra.');
        }

        $unit = $this->db->table('core_organization_units')
            ->where('id', self::ORGANIZATION_UNIT_ID)
            ->where('organization_id', self::ORGANIZATION_ID)
            ->where('status', 'active')
            ->where('deleted_at', null)
            ->get()->getRowArray();

        if ($unit === null) {
            throw new RuntimeException('Tenant migration aborted: unit ID 3 does not belong to organization ID 2.');
        }
    }

    private function assertAppsTableExists(BaseConnection $apps, string $table): void
    {
        $row = $apps->query(
            'SELECT COUNT(*) AS total FROM information_schema.TABLES
             WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = ?',
            [$table]
        )->getRowArray();

        if ((int) ($row['total'] ?? 0) !== 1) {
            throw new RuntimeException('Tenant migration aborted: cakra_apps.' . $table . ' does not exist.');
        }
    }

    private function ensureTenantColumn(BaseConnection $apps, string $table, string $column): void
    {
        if ($this->appsFieldExists($apps, $table, $column)) {
            return;
        }

        $apps->query(
            'ALTER TABLE ' . $table . ' ADD COLUMN ' . $column . ' BIGINT UNSIGNED NULL'
        );
    }

    private function assertExistingTenantValue(BaseConnection $apps, string $table, string $column, int $tenantId): void
    {
        if (! $this->appsFieldExists($apps, $table, $column)) {
            return;
        }

        $row = $apps->query(
            'SELECT COUNT(*) AS total FROM ' . $table .
            ' WHERE ' . $column . ' IS NOT NULL AND ' . $column . ' <> 0 AND ' . $column . ' <> ?',
            [$tenantId]
        )->getRowArray();

        if ((int) ($row['total'] ?? 0) > 0) {
            throw new RuntimeException(
                'Tenant migration preflight failed: ' . $table . '.' . $column
                . ' contains a non-empty value outside the confirmed tenant mapping.'
            );
        }
    }

    private function backfillTenantColumn(BaseConnection $apps, string $table, string $column, int $tenantId): void
    {
        $apps->query(
            'UPDATE ' . $table . ' SET ' . $column . ' = ?
             WHERE ' . $column . ' IS NULL OR ' . $column . ' = 0',
            [$tenantId]
        );
    }

    private function assertTenantColumnValue(BaseConnection $apps, string $table, string $column, int $tenantId): void
    {
        $row = $apps->query(
            'SELECT COUNT(*) AS total FROM ' . $table . '
             WHERE ' . $column . ' IS NULL OR ' . $column . ' <> ?',
            [$tenantId]
        )->getRowArray();

        if ((int) ($row['total'] ?? 0) > 0) {
            throw new RuntimeException(
                'Tenant migration aborted: ' . $table . '.' . $column
                . ' contains values outside the confirmed tenant mapping.'
            );
        }
    }

    private function makeTenantColumnNotNull(BaseConnection $apps, string $table, string $column): void
    {
        $row = $apps->query(
            'SELECT COLUMN_TYPE FROM information_schema.COLUMNS
             WHERE TABLE_SCHEMA = DATABASE()
               AND TABLE_NAME = ?
               AND COLUMN_NAME = ?',
            [$table, $column]
        )->getRowArray();

        $columnType = strtoupper(trim((string) ($row['COLUMN_TYPE'] ?? '')));

        if (!preg_match(
            '/^(TINYINT|SMALLINT|MEDIUMINT|INT|INTEGER|BIGINT)(?:\\([0-9]+\\))?(?: UNSIGNED)?$/',
            $columnType
        )) {
            throw new RuntimeException(
                'Tenant migration aborted: unsupported type for ' . $table . '.' . $column . '.'
            );
        }

        // Preserve the existing integer width and signedness; only enforce NOT NULL.
        $apps->query(
            'ALTER TABLE ' . $table . ' MODIFY COLUMN ' . $column . ' ' . $columnType . ' NOT NULL'
        );
    }

    private function ensureIndex(BaseConnection $apps, string $table, string $index, string $sql): void
    {
        $row = $apps->query(
            'SELECT COUNT(*) AS total FROM information_schema.STATISTICS
             WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = ? AND INDEX_NAME = ?',
            [$table, $index]
        )->getRowArray();

        if ((int) ($row['total'] ?? 0) === 0) {
            $apps->query($sql);
        }
    }

    private function appsFieldExists(BaseConnection $apps, string $table, string $column): bool
    {
        $row = $apps->query(
            'SELECT COUNT(*) AS total FROM information_schema.COLUMNS
             WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = ? AND COLUMN_NAME = ?',
            [$table, $column]
        )->getRowArray();

        return (int) ($row['total'] ?? 0) > 0;
    }

    private function enforceSingleDefaultMembership(): void
    {
        $duplicate = $this->db->query(
            'SELECT user_id FROM core_organization_memberships
             WHERE is_default = 1 GROUP BY user_id HAVING COUNT(*) > 1 LIMIT 1'
        )->getRowArray();

        if ($duplicate !== null) {
            throw new RuntimeException(
                'Membership migration aborted: a user has more than one default organization.'
            );
        }

        $this->ensureGeneratedColumn(
            'core_organization_memberships',
            'default_user_id',
            'ALTER TABLE core_organization_memberships
             ADD COLUMN default_user_id INT UNSIGNED
             GENERATED ALWAYS AS (IF(is_default = 1, user_id, NULL)) VIRTUAL',
            'ifis_default=1,user_id,null'
        );

        $index = $this->db->query(
            'SELECT COUNT(*) AS total FROM information_schema.STATISTICS
             WHERE TABLE_SCHEMA = DATABASE()
               AND TABLE_NAME = ?
               AND INDEX_NAME = ?',
            ['core_organization_memberships', 'uq_core_membership_single_default']
        )->getRowArray();

        if ((int) ($index['total'] ?? 0) === 0) {
            $this->db->query(
                'ALTER TABLE core_organization_memberships
                 ADD UNIQUE KEY uq_core_membership_single_default (default_user_id)'
            );
        }
    }

    private function enforceSingleDefaultUnitPerMembership(): void
    {
        $duplicate = $this->db->query(
            'SELECT membership_id
             FROM core_organization_membership_units
             WHERE is_default = 1
             GROUP BY membership_id
             HAVING COUNT(*) > 1
             LIMIT 1'
        )->getRowArray();

        if ($duplicate !== null) {
            throw new RuntimeException(
                'Membership unit migration aborted: a membership has more than one default unit.'
            );
        }

        $this->ensureGeneratedColumn(
            'core_organization_membership_units',
            'default_membership_id',
            'ALTER TABLE core_organization_membership_units
             ADD COLUMN default_membership_id BIGINT UNSIGNED
             GENERATED ALWAYS AS (
                IF(is_default = 1, membership_id, NULL)
             ) VIRTUAL',
            'ifis_default=1,membership_id,null'
        );

        $index = $this->db->query(
            'SELECT COUNT(*) AS total
             FROM information_schema.STATISTICS
             WHERE TABLE_SCHEMA = DATABASE()
               AND TABLE_NAME = ?
               AND INDEX_NAME = ?',
            [
                'core_organization_membership_units',
                'uq_membership_single_default',
            ]
        )->getRowArray();

        if ((int) ($index['total'] ?? 0) === 0) {
            $this->db->query(
                'ALTER TABLE core_organization_membership_units
                 ADD UNIQUE KEY uq_membership_single_default (default_membership_id)'
            );
        }
    }

    private function ensureGeneratedColumn(
        string $table,
        string $column,
        string $createSql,
        string $expectedExpression
    ): void {
        if (! $this->fieldExists($table, $column)) {
            $this->db->query($createSql);
        }

        $row = $this->db->query(
            'SELECT GENERATION_EXPRESSION
             FROM information_schema.COLUMNS
             WHERE TABLE_SCHEMA = DATABASE()
               AND TABLE_NAME = ?
               AND COLUMN_NAME = ?',
            [$table, $column]
        )->getRowArray();

        $expression = strtolower((string) ($row['GENERATION_EXPRESSION'] ?? ''));
        $normalized = preg_replace('/[\s\x60()]/', '', $expression);

        if (
            !is_string($normalized)
            || !str_contains($normalized, $expectedExpression)
        ) {
            throw new RuntimeException(
                'Membership migration aborted: ' . $table . '.' . $column
                . ' must be the expected generated column before uniqueness can be enforced.'
            );
        }
    }

    private function fieldExists(string $table, string $field): bool
    {
        $row = $this->db->query(
            'SELECT COUNT(*) AS total FROM information_schema.COLUMNS
             WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = ? AND COLUMN_NAME = ?',
            [$table, $field]
        )->getRowArray();

        return (int) ($row['total'] ?? 0) > 0;
    }

    public function down(): void
    {
        // Keep tenant ownership data and constraints on rollback.
    }
}
