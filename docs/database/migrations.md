# Migration policy

## Authoritative locations

- `cakra`: `app/Database/Migrations` and `app/Database/Seeds`.
- `cakra_apps`: `modules/Core/Database/Migrations` and
  `modules/Core/Database/Seeds`.

## Rules

1. One migration changes one database only.
2. Every migration declares and uses its intended connection explicitly.
3. Never assume CI4's default migration path discovers module migrations.
4. Migration history must be stored in the database being migrated.
5. Use forward-only migrations for destructive/irreversible production changes;
   document a compensating recovery procedure instead of pretending rollback is
   safe.
6. Avoid fixed organization or unit IDs. Resolve tenant bootstrap targets by
   validated stable identifiers and fail before DDL/DML when they are ambiguous.
7. Make backfills deterministic, bounded, observable, and safe to re-run.
8. Add preflight checks for duplicate keys, orphan rows, null ownership, and
   incompatible legacy data.
9. Do not place production business/authentication data in seeders.
10. Test empty install, upgrade from supported schema, rerun behavior, and
    recovery on disposable databases.

## Required migration review

Each change must state database, migration class, expected DDL/DML, lock and
downtime risk, backfill behavior, verification query, failure behavior, and
recovery procedure.

## Outstanding implementation

The current CI4 config points its default migration file path to
`app/Database`. A module-aware runner for `modules/Core/Database` and explicit
selection of the `apps` connection must be implemented and tested before
relying on this layout in deployment.
