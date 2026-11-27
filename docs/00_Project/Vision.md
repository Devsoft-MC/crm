# Product Vision

| Field | Value |
|---|---|
| Standard | Nexovant Development Standard (NDS) |
| Version | 1.0 |
| Status | Approved governance baseline |
| Owner | Nexovant Solutions Architecture |

## Vision

Nexovant Insurance CRM will be a secure, dependable, and evolvable commercial SaaS platform that supports approved insurance operations through a consistent experience across web and future mobile clients.

The product will be built incrementally over several years. Its architecture and documentation must make each change understandable, testable, reviewable, and reversible without forcing unrelated modules to change.

## Current boundary

The repository contains the technical foundation and NDS 1.0 only. Named modules in the documentation tree are planning placeholders, not approved scope. They do not authorize business logic, data models, tables, endpoints, permissions, or user interfaces.

## Measures of success

- A new contributor can identify the applicable specification, decision, coding, database, API, UI, testing, and deployment rules before changing code.
- Every implemented behavior traces to approved business rules and acceptance criteria.
- Architectural dependencies remain explicit and enforceable.
- Database and API changes are versioned, compatible where required, and operationally observable.
- Documentation and implementation remain synchronized in the same change.

## Governance authority

NDS is the default engineering standard for this repository. A deviation requires an approved architectural decision recorded in `DecisionLog.md`; undocumented deviations are defects.
