# Schema inventory: `cakra`

## Snapshot facts

- Source: `modules/cakra.sql`
- Database: `cakra`
- Snapshot server: MySQL 8.4.3
- Tables in dump: 37 (36 application tables plus CI4's `migrations` history table)
- ALTER statements: 83
- Data-bearing tables in dump: 27; these rows are intentionally not part of the baseline migration.

## Ownership

- CI4 connection group: `default`
- Migration source: `app/Database/Migrations`
- Seed source: `app/Database/Seeds`

## Domains

Authentication and sessions; Shield groups and permissions; organization, unit, membership and membership-unit data; menus; route registry and permission/verb mappings; user profile and profile photo; settings; storage metadata; email templates; developer recovery and audit records.

## Baseline

`2026-12-04-000001_CakraBaselineSchema.php` contains the 36 application-table definitions and all 83 ALTER statements from the snapshot. The `migrations` table is left to CI4.

Do not seed live users, identities, token hashes, sessions, recovery secrets, or production business data from the dump.
