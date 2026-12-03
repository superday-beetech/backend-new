# Schema inventory: `cakra_apps`

## Scope

This document describes the application/ERP database. Exact columns, indexes,
foreign keys, and row counts must be generated from the current schema and
verified against the live database.

## Ownership

- CI4 connection group: `apps`
- Database name: `cakra_apps`
- Migration source: `modules/Core/Database/Migrations`
- Seed source: `modules/Core/Database/Seeds`

## Domain areas to inventory

The application database contains operational domains such as catalog/master
data, pharmacy, sales/POS, inventory, procurement, finance, distribution,
logistics, and returns. The inventory must be derived from the actual current
schema rather than assuming every module has the same tenancy model.

## Required inventory fields

For every table, record: purpose, owning module, primary key, foreign keys,
unique constraints, indexes, organization/unit ownership, shared-vs-tenant data
classification, soft-delete behavior, migration owner, and transactional
retention requirements.

## Tenant review

For every tenant-owned table, verify that organization scope is represented and
enforced. For every child table, verify parent-child tenant consistency at the
database and service layers where feasible. Nullable organization IDs must have
an explicit shared-data meaning; null must not become an accidental bypass.
