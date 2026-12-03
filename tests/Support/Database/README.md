# Database test support

Reusable test-only database configuration, connection lifecycle helpers, schema
reset utilities, and assertions belong here.

Rules:
- Never point tests at the development or production databases.
- Use isolated databases named for the test environment.
- Keep the `cakra` and `cakra_apps` connections explicit; do not silently
  fall back to the default connection.
- Destructive setup must verify the active environment and database name first.
- Do not import production credentials or production data.
