# Database audit — baseline

## Status

Static configuration review only. This is not a claim that the application has
passed migration, integration, or production-data tests.

## Verified from repository files

- `app/Config/Database.php` defines `default` as database `cakra`.
- `app/Config/Database.php` defines `apps` as database `cakra_apps`.
- `defaultGroup` is `default`; the testing environment switches it to
  `tests`.
- The built-in `tests` connection uses SQLite `:memory:` with prefix
  `db_`.
- `app/Config/Database.php` sets local MySQL credentials to `root` with an
  empty password and enables `DBDebug` for both configured MySQL groups.
- `app/Config/Migrations.php` uses the migration table name `migrations`,
  enables migrations, and has migration locking disabled.
- The configured migration file path in `Database.php` is
  `APPPATH/Database`; it does not by itself establish discovery of
  `modules/Core/Database`.
- Before this change, Composer's test support namespace pointed to
  `tests/_support`; it now points to the requested `tests/Support` path.

## Findings requiring action

1. **Migration routing is not yet proven.** Implement and test an explicit runner
   for `modules/Core/Database` on the `apps` connection.
2. **SQLite-only tests are insufficient for MySQL behavior.** Add isolated
   MySQL CI coverage for both database groups.
3. **Local credentials are unsafe as production defaults.** Move credentials
   to environment configuration and use least-privilege database users before
   production deployment.
4. **Migration locking is disabled.** Decide and test a deployment lock strategy
   to prevent concurrent migration runs.
5. **Migration recovery is not yet demonstrated.** Perform failure/retry and
   restore drills on disposable databases.

## Not verified in this baseline

- Runtime migration execution and migration history for either database.
- Whether every migration targets its intended connection.
- Full schema parity between dumps and live databases.
- Tenant isolation across all module queries and nested child records.
- Auth/RBAC behavior under real HTTP sessions and permission changes.
- MySQL-specific SQL, locking, generated columns, and concurrency behavior.
- PHPUnit results. No test run is represented by this document.

## Evidence standard

Promote a finding to verified only with a reproducible test, command output,
CI run, or live schema evidence. Record commit SHA, environment, command,
result, and relevant file/line references in subsequent reports.
