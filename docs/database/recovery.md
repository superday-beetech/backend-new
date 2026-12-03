# Database recovery runbook

## Before migration

1. Confirm the deployment target and both database names.
2. Verify a restorable backup exists for each affected database.
3. Record current migration versions independently for `cakra` and
   `cakra_apps`.
4. Run preflight checks and retain their output.
5. Confirm no test or development process can point at production.

## Failure handling

- Stop subsequent migrations for the affected database.
- Preserve migration logs and the exact failed migration identifier.
- Determine whether the failure occurred before DDL, during DDL, during a
  backfill, or after the migration-history write.
- Do not blindly rerun a partially applied DDL migration.
- Restore only from a verified backup or execute a reviewed compensating
  migration.
- Verify foreign keys, indexes, row counts, tenant ownership, and application
  health before reopening traffic.

## Cross-database recovery

The two databases do not share an atomic transaction. If one database migration
succeeds and the other fails, record the split state and follow the specific
recovery plan for each database. Never mark the overall deployment successful
until both database states are verified.

## Restore drill

A backup is not considered operationally proven until a restore has been
performed in an isolated environment and the restored schema and critical
application queries have been checked.
