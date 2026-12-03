# Tenant isolation report

## Status: not yet proven

This report is an explicit test matrix, not a declaration that tenant isolation
has passed.

## Required matrix

| Scenario | Expected result | Result |
|---|---|---|
| Organization A lists records | Only A records returned | Not run |
| Organization A requests B record by ID | Denied or not found without disclosure | Not run |
| Organization A creates child under B parent | Rejected | Not run |
| Organization A updates/deletes B record | Denied | Not run |
| Counts, search, export, pagination | Same tenant scope as list query | Not run |
| Organization switch | Context and permissions recalculated | Not run |
| Shared master data | Only explicitly shared records visible | Not run |
| Unit-level scope | Only authorized organization units visible | Not run |
| Background jobs/API tokens | Tenant context cannot be omitted or spoofed | Not run |

## Test fixture model

Use at least two organizations (A and B), multiple units in each organization,
users with different memberships, and records linked across parent/child
relationships. Include deliberately invalid cross-tenant references to prove
rejection.

## Acceptance criteria

Every read, write, count, export, nested relation, and background operation must
apply the same tenant boundary. A passing list endpoint alone is not sufficient.
