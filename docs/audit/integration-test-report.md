# Integration test report

## Status: not executed

| Area | Required verification | Result |
|---|---|---|
| Auth | Login, logout, session persistence, CSRF, inactive account | Not run |
| RBAC | Default deny, group/user permissions, HTTP verb policy | Not run |
| Tenant | Organization switching, query scoping, cross-tenant denial | Not run |
| Sales | Sale lifecycle, stock impact, payment and rollback | Not run |
| Inventory | Stock movement, concurrency, non-negative policy | Not run |
| Finance | Posting, balancing, idempotency, reversal | Not run |

## Environment requirement

Run against isolated test databases. SQLite unit tests do not substitute for
MySQL integration tests. Record database server version, schema migration
version, fixture version, and commit SHA.

## Run record

For every test run, include exact command, CI URL or log reference, pass/fail/
skipped counts, and reproducible failure details. Do not include credentials
or production personal data.
