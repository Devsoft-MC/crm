# Clean Architecture

## Intent

Clean Architecture protects business behavior from delivery, persistence, and vendor concerns. Dependencies point toward stable policy. Each boundary is enforced through project references, interfaces, review, and future architecture tests.

## Layers

### Domain

Owns approved entities, value objects, domain services, invariants, and domain events. It has no dependency on Application, Infrastructure, API, Web, EF Core, or transport models. The project is intentionally empty until a module is approved.

### Application

Owns use cases, commands, queries, orchestration, validation, ports, and application result contracts. It depends on Domain and narrowly approved Shared contracts. It does not know how HTTP, PostgreSQL, UI, or external vendors implement its ports.

### Infrastructure

Implements Application ports for persistence and external systems. It owns EF Core configuration, the `DbContext`, migrations, repositories when justified, and technical services. It contains no presentation logic and must not become the owner of business rules.

### API

Hosts versioned HTTP contracts and composes Application with Infrastructure. It owns controllers, transport mapping, Problem Details, CORS, health routes, versioning, and HTTP middleware. Controllers remain thin and contain no business rules.

### Web

Hosts Blazor presentation. It communicates through approved API client boundaries and must not reference Infrastructure or access the database directly.

### Shared

Contains deliberately transport-neutral contracts and cross-host constants/configuration with clear ownership. Shared is not a dumping ground and must not contain domain behavior or create coupling between unrelated modules.

## Dependency direction

```text
Web ───────────────────────────────> Shared
API ─────────> Application ────────> Domain
 │                  │
 └────────> Infrastructure ────────> Domain
                    │
                    └──────────────> Shared
```

Composition roots may know concrete implementations; business code may not. See `DependencyRules.md` for the enforceable matrix.

## Module organization

After approval, organize application behavior by feature/use case rather than one global folder per technical type. Keep each module's vocabulary and ownership explicit. Do not create empty abstractions, generic repositories, or cross-module services in anticipation of future work.

## Boundary rules

- Map between API DTOs, application models, domain types, and persistence configuration explicitly.
- Dependencies across modules use approved contracts, not direct mutation of another module's data.
- Transactions align with aggregate/use-case boundaries and are controlled by Application through a port.
- Infrastructure failures are translated before crossing into business-facing contracts.
- Cross-cutting concerns are applied through pipeline behavior, middleware, decorators, or host configuration without hiding business decisions.
