# Database Naming Standards

## General conventions

- Use lowercase `snake_case` for schemas, tables, columns, constraints, sequences, indexes, and views.
- Use English nouns. Tables use plural nouns; columns use singular nouns.
- Avoid PostgreSQL reserved words, abbreviations that are not ubiquitous, type prefixes, and names that encode implementation history.
- Use the default application schema only when explicitly configured; otherwise define a module-owned schema through an approved decision.
- Keep identifiers within PostgreSQL's 63-byte limit and use the same deterministic abbreviations across the database.

## Primary keys

- Use a single column named `id` unless an approved design requires a composite or natural key.
- Name constraints `pk_<table>`.
- Select the key type based on scale, distribution, and exposure requirements; do not choose a type by habit.
- Public identifiers must not reveal sensitive sequence or volume information.

## Foreign keys

- Name columns `<referenced_singular_table>_id`; include a role qualifier when multiple references target the same table.
- Name constraints `fk_<table>__<referenced_table>__<column>`.
- Define delete behavior explicitly. Cascading delete requires documented aggregate ownership and review.
- Index foreign-key columns used in joins or referential actions.

## Index naming

- Use `ix_<table>__<column_1>_<column_n>` for non-unique indexes.
- Add a short purpose suffix for expression, partial, or specialized indexes when columns alone are ambiguous.
- Every index proposal must reference a query or constraint and consider write cost.
- Do not add speculative indexes.

## Unique constraints

- Use `uq_<table>__<column_1>_<column_n>`.
- Prefer a unique constraint for a domain invariant and a unique index only when PostgreSQL-specific features such as a predicate are required.
- Document case, whitespace, null, collation, and soft-delete semantics.

## Timestamp fields

- Use the `_at_utc` suffix, such as `created_at_utc` and `completed_at_utc`.
- Store instants as `timestamptz` and convert at system boundaries.
- Use `_date` for date-only values and `_time` only for deliberate local-time values with documented timezone semantics.
- Database defaults must be explicit in EF Core mappings and migrations.

## Audit fields

Audited tables use the following where applicable:

| Column | Meaning |
|---|---|
| `created_at_utc` | Immutable creation instant |
| `created_by` | Stable actor identifier that created the row |
| `modified_at_utc` | Last modification instant |
| `modified_by` | Stable actor identifier that last modified the row |

Actor identifiers must not create an undeclared cross-module foreign key. Audit requirements, data type, immutability, and machine-initiated actions must be defined in the module specification.

## Soft delete rules

- Soft delete is not the default; use it only for an approved retention, recovery, or audit requirement.
- Standard fields are `is_deleted`, `deleted_at_utc`, and `deleted_by`.
- The delete operation must set all applicable fields atomically.
- Queries must exclude deleted rows by default, while privileged recovery or audit access remains explicit.
- Unique constraints must define behavior for deleted rows, commonly through reviewed partial unique indexes.
- Soft deletion does not satisfy legal erasure on its own.

## History tables

- Use `<table>_history` and identify the source row, revision, operation, effective timestamp, and actor.
- History is immutable and has documented retention, access, and purge rules.
- Decide between application-managed history, temporal modeling, event records, or database mechanisms through an architecture decision.
- Never create a history table without a defined consumer and restoration/audit use case.

## Migration rules

- Create migrations only for approved registry entries.
- Use descriptive PascalCase names such as `AddApprovedDocumentMetadata`; never use `Initial`, `Update`, or ticket-only names.
- One migration represents one cohesive deployable schema change.
- Review generated SQL, locks, data movement, table rewrites, and downgrade behavior.
- Use expand-and-contract for breaking or zero-downtime changes; deploy compatible application code before removing old structures.
- Never edit an applied migration or use automatic production migration on application startup.
- Backfills must be bounded, restartable, observable, and separated from transactional schema changes when risk warrants.
- Test forward deployment and the documented recovery path against production-like data volumes.
