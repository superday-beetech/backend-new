# Migration implementation

## Database ownership

| Database | CI4 connection group | Migration source | Seed source |
|---|---|---|---|
| `cakra` | `default` | `app/Database/Migrations` | `app/Database/Seeds` |
| `cakra_apps` | `apps` | `modules/Core/Database/Migrations` | `modules/Core/Database/Seeds` |

## Baseline migrations added

The checked-in SQL snapshots were converted into complete baseline schema migrations:

- `App\\Database\\Migrations\\CakraBaselineSchema`: 36 tables, 83 ALTER statements. The original `migrations` history table is deliberately excluded; CI4 owns migration history.
- `Modules\\Core\\Database\\Migrations\\Apps\\CakraAppsBaselineSchema`: 50 tables, 133 ALTER statements; explicitly uses the `apps` connection group. It lives in a dedicated sub-namespace so it does not get mixed with legacy Core migrations.

The migrations include table definitions, indexes, primary keys, unique constraints, and foreign-key changes represented by the source dump's CREATE/ALTER statements. The source snapshots remain `modules/cakra.sql` and `modules/cakra_apps.sql`.

## Important: baseline is for empty databases

Both baseline migrations stop immediately if any application table already exists. This is intentional: running a baseline against an existing database could collide with existing tables, indexes, constraints, or live data.

For a new installation, create two empty MySQL databases first, then run each namespace against its intended connection:

```bash
php spark migrate --namespace App
php spark migrate --namespace 'Modules\\Core\\Database\\Migrations\\Apps' --group apps
php spark db:seed CoreBootstrapSeeder
php spark migrate --namespace 'Modules\\Core'
```

The sequence matters because the legacy Core boundary migrations are intentionally on the `cakra` connection and backfill `cakra_apps` through an explicit second connection. `CoreBootstrapSeeder` inserts only the two organizations and three organization units from the snapshot; it creates no users or memberships. The `cakra_apps` baseline has a separate namespace to avoid running the legacy Core migrations against the wrong database. The module baseline also declares `$DBGroup = 'apps'`, so it cannot silently fall back to `default`.

## Existing installations / adoption

Do not run these baseline migrations on the populated `cakra` or `cakra_apps` databases. Existing installations need a separate adoption procedure:

1. Take and verify independent backups of both databases.
2. Compare every live table, column, index, primary key, unique key, and foreign key against the checked-in snapshot.
3. Resolve schema drift explicitly; do not assume matching table names mean matching schemas.
4. Only after exact verification, record the baseline version in that database's CI4 `migrations` history using the project's supported migration-history mechanism.
5. Run a read-only verification and confirm the next migration starts after the baseline.

No command in this change marks a populated database as migrated automatically.

## Data and seed policy

The SQL dumps contain authentication identities, token hashes, sessions, recovery records, user profiles, customer data, and operational transactions. Those rows are not copied into migration files or automatic seeders. Importing them into a fresh environment would copy credentials/session material and historical business transactions.

Seeders should contain only reviewed, non-sensitive reference data (for example stable lookup values) and must be idempotent. Production users, credentials, tokens, sessions, and transactional records must be migrated through a separately approved data-migration process.

## Rollback

The baseline `down()` drops only the tables owned by its database, with foreign-key checks temporarily disabled. It is destructive. Never use rollback against a populated or production database. Restore from the verified database backup instead.

## Required verification still pending

The migration files have been committed, but execution against disposable MySQL 8.x databases has not yet been run in this environment. Before production use, run both migrations on empty isolated databases, compare resulting schema to the SQL snapshots, test rollback on disposable databases, and test existing-database adoption separately.
