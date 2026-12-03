# Schema inventory: `cakra_apps`

## Snapshot facts

- Source: `modules/cakra_apps.sql`
- Database: `cakra_apps`
- Snapshot server: MySQL 8.4.3
- Tables in dump: 50
- ALTER statements: 133
- Data-bearing tables in dump: 36; these rows are intentionally not part of the baseline migration.

## Ownership

- CI4 connection group: `apps`
- Migration source: `modules/Core/Database/Migrations`
- Seed source: `modules/Core/Database/Seeds`

## Domains

The snapshot contains product/pharmacy master data, customers and suppliers, sales/POS, sale items and payments, stock movements and stock opname, procurement and goods receipts, purchase returns, distribution orders and deliveries, cash transactions, expenses, prescriptions, product recalls, and supporting reference tables.

## Baseline

`2026-12-04-000001_CakraAppsBaselineSchema.php` contains all 50 table definitions and all 133 ALTER statements from the snapshot. It explicitly selects the `apps` connection.

## Tenant review still required

A complete schema baseline does not prove tenant isolation. Review organization and unit ownership, nullable shared records, and composite parent-child foreign keys independently. Do not seed historical customers, orders, sales, payments, stock movements, or other transactional rows from the dump.
