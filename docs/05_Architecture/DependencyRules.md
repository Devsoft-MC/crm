# Dependency Rules

## Project reference matrix

`Allowed` means the dependency may be introduced when required; it is not permission to add speculative references.

| From \ To | Domain | Application | Infrastructure | Shared | API | Web |
|---|---:|---:|---:|---:|---:|---:|
| Domain | — | Forbidden | Forbidden | Forbidden by default | Forbidden | Forbidden |
| Application | Allowed | — | Forbidden | Allowed, narrowly | Forbidden | Forbidden |
| Infrastructure | Allowed | Allowed | — | Allowed, narrowly | Forbidden | Forbidden |
| Shared | Forbidden | Forbidden | Forbidden | — | Forbidden | Forbidden |
| API | Allowed only when mapping requires it | Allowed | Allowed | Allowed | — | Forbidden |
| Web | Forbidden | Forbidden by default | Forbidden | Allowed | Forbidden as a project reference | — |

Web communicates with the running API through HTTP client contracts; it does not reference the API project assembly.

## Package rules

- Domain has no framework, ORM, transport, UI, or vendor packages.
- Application may use framework-neutral abstractions but not ASP.NET Core, EF Core providers, or UI packages.
- Infrastructure owns EF Core/Npgsql and vendor SDK implementations.
- API owns HTTP, OpenAPI, middleware, and host composition packages.
- Web owns Blazor presentation packages.
- Shared stays small and avoids dependencies that force consumers to carry unrelated frameworks.

## Module rules

- A module owns its state and invariants.
- Cross-module operations use explicit Application contracts and cannot reach into another module's repositories or tables.
- Cycles between modules are forbidden. Extract a stable concept only after ownership review; do not solve cycles with a `Common` dumping ground.
- Events across boundaries define delivery, ordering, idempotency, and failure semantics before implementation.

## Enforcement

- Review every project and package reference.
- Add automated architecture tests as part of the quality baseline.
- Treat reflection, service location, dynamic loading, static global state, and direct database access as dependencies subject to the same rules.
- A necessary exception requires an approved decision with scope, risk, owner, and removal/review condition.
