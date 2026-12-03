# Schema inventory: `cakra`

## Scope

This document describes the primary/authentication database. The source of truth
for exact columns, indexes, constraints, and row counts is the current schema
dump and live database inspection; this document is not a replacement for either.

## Ownership

- CI4 connection group: `default`
- Database name: `cakra`
- Migration source: `app/Database/Migrations`
- Seed source: `app/Database/Seeds`

## Domain areas to inventory

- Authentication and sessions (CodeIgniter Shield tables and application users)
- RBAC groups, permissions, and assignments
- Organizations, organization units, memberships, and membership-unit links
- Navigation menus and menu-group assignments
- Dynamic route registry and route permission/verb mappings
- User profiles and profile photos
- Settings, email templates, and storage metadata
- Developer recovery and audit records

## Required inventory fields

For every table, record: purpose, owner/domain, primary key, foreign keys,
unique constraints, indexes, tenant ownership, soft-delete behavior, sensitive
columns, migration owner, and whether rows are reference, configuration, or
transactional data.

## Known review point

The current connection config sets the default group to `default` and maps it
to `cakra`. Confirm every migration and seeder in this directory uses that
connection intentionally. Do not copy live authentication/session rows into
seed data.
