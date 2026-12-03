# Database architecture

## Database ownership

| Database | CI4 connection group | Migration source |
|---|---|---|
| `cakra` | `default` | `app/Database/Migrations` and `app/Database/Seeds` |
| `cakra_apps` | `apps` | `modules/Core/Database/Migrations` and `modules/Core/Database/Seeds` |

This ownership is intentional. Do not move application-database migrations into
`app/Database`, and do not place the main `cakra` migration history under
`modules/Core`.

## Current connection configuration observed

- `app/Config/Database.php` defines `default` with database `cakra`.
- The same file defines `apps` with database `cakra_apps`.
- `defaultGroup` is `default`.
- In the `testing` environment, CI4 changes `defaultGroup` to `tests`.
- The existing `tests` connection uses SQLite `:memory:`; this is useful for
  fast isolated tests but does not validate MySQL-specific behavior.

## Migration execution boundary

CI4's configured migration file path currently points to `APPPATH/Database`.
That setting alone does not prove that the module migration directory is
discovered or executed against the `apps` connection. A dedicated, explicit
migration runner/command is required for `modules/Core/Database`; it must
select the `apps` connection and maintain migration history in that database.

Never run migrations for both databases as an implicit side effect of one
unscoped command. Deployment tooling must report the selected database,
migration namespace/path, and current migration version before applying DDL.

## Safety invariants

1. Test processes must never connect to non-test database names.
2. Tenant-owned reads and writes must be scoped by organization context.
3. Child records must be validated against the tenant ownership of their parent.
4. Shared/global master data must have an explicit ownership policy.
5. Cross-database DDL is not atomic. Each database migration must be independently
   observable, retry-safe where possible, and have a documented recovery path.
6. Schema changes must preserve existing tables, data, route contracts, and API
   behavior unless a separately reviewed migration explicitly changes them.
