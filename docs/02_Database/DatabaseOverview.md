# Database Overview

## Purpose

PostgreSQL is the system-of-record database. Entity Framework Core is the approved ORM and migrations mechanism. The server environment document lists 21 tables in `nexovant_insurance`. The application foundation provides `DbContext` connectivity and has yet to map or manage those tables. See the [Table Registry](TableRegistry.md) for the source inventory and verification status.

## Ownership

- A table has exactly one owning module.
- Only the owning module may define its schema and write semantics.
- Other modules access owned behavior through application contracts, not direct table coupling.
- Shared tables require an approved architecture decision and a named lifecycle owner.

## Design process

1. Approve the module specification and business rules.
2. Model domain invariants without persistence concerns.
3. Propose tables, constraints, indexes, retention, classification, and expected scale.
4. Update `TableRegistry.md` with `Planned` entries.
5. Review naming, ownership, data protection, concurrency, and migration/rollback strategy.
6. Mark registry entries `Approved` before creating mappings or migrations.
7. Validate generated SQL in an integration environment.
8. Update the registry to `Created` only after the migration is merged.

## Baseline rules

- Use normalized relational design unless measured needs and an approved decision justify denormalization.
- Enforce invariants with database constraints where technically possible, as well as in the domain.
- Use UTC timestamps and PostgreSQL `timestamptz`.
- Use explicit maximum lengths and numeric precision.
- Avoid database-specific logic that duplicates domain rules unless an approved operational reason exists.
- Do not expose persistence models as API contracts.
- Do not store secrets in application tables.
- Classify personal and sensitive data and document retention and deletion obligations before implementation.

## Environments

Each environment uses an isolated database and credentials. Production access is least-privileged, audited, encrypted in transit, and supplied through managed secrets. Production data must not be copied into lower environments without an approved, verified anonymization process.
