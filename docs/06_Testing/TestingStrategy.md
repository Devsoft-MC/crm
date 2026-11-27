# Testing Strategy

## Objective

Testing provides evidence that approved behavior, architecture, data integrity, contracts, security, and deployment characteristics are correct. Tests are product assets and follow the same naming, review, and maintenance standards as production code.

The foundation currently has no test projects because it contains no business behavior. Test projects must be introduced with the first approved implementation slice; the CI workflow already runs `dotnet test`.

## Test levels

### Unit tests

- Verify domain invariants, value objects, pure policies, validators, and isolated application behavior.
- Remain deterministic, fast, parallel-safe, and independent of network, database, filesystem, clock, and random state unless those dependencies are controlled.
- Test observable behavior rather than private implementation.

### Application tests

- Verify command/query orchestration, port interactions, transaction intent, cancellation, and failure mapping.
- Use fakes only at owned boundaries and avoid mocks that reproduce implementation line by line.

### Integration tests

- Verify EF Core mappings, constraints, migrations, transactions, queries, serialization, middleware, and infrastructure adapters.
- Use a supported real PostgreSQL instance for database behavior; do not use EF Core InMemory as evidence of PostgreSQL correctness.
- Isolate test data and make cleanup reliable.

### API contract tests

- Verify routes, versions, OpenAPI, request/response schemas, status codes, headers, validation, Problem Details, pagination, and compatibility.
- Host the API through its production registration path with controlled dependencies.

### UI tests

- Component tests verify states, accessibility semantics, validation, and interactions.
- A small set of end-to-end tests covers critical user journeys in production-like builds.
- Test loading, empty, success, error, reconnect/offline where applicable, keyboard, focus, and responsive behavior.

### Architecture tests

- Enforce project reference, namespace, layer, and module rules from `DependencyRules.md`.
- Fail CI when forbidden dependencies or placements appear.

### Non-functional tests

Security, performance, concurrency, resilience, accessibility, migration, backup/restore, and recovery tests are required when risk or acceptance criteria demand them. Define measurable thresholds before running the test.

## Test project convention

Use a top-level `tests` directory with projects named after the production boundary and test level, for example:

```text
tests/
├── Nexovant.InsuranceCRM.Domain.UnitTests/
├── Nexovant.InsuranceCRM.Application.UnitTests/
├── Nexovant.InsuranceCRM.Infrastructure.IntegrationTests/
├── Nexovant.InsuranceCRM.Api.ContractTests/
├── Nexovant.InsuranceCRM.Web.ComponentTests/
└── Nexovant.InsuranceCRM.ArchitectureTests/
```

Add only projects justified by approved implementation and include them in the solution and CI.

## Naming and structure

- Name test classes `<Subject>Tests`.
- Name tests `MethodOrBehavior_State_ExpectedOutcome` or use another single team-approved convention consistently.
- Follow Arrange, Act, Assert without comments when the structure is already clear.
- Prefer builders/factories with valid defaults over large shared fixtures.
- Each failure should explain one behavior; parameterize meaningful variations.

## Coverage and quality

- Coverage identifies untested paths; it is not a substitute for risk-based assertions.
- Changed business rules require positive, negative, boundary, and relevant concurrency tests.
- A flaky test is a defect: quarantine only with an owner, issue, expiry, and retained visibility.
- Do not weaken assertions, add arbitrary delays, or share mutable state to make tests pass.

## CI gates

Restore, build, analyzers, tests, and publish must succeed. Future gates should include formatting, architecture, contract compatibility, dependency/security scanning, migration validation, and coverage reporting when their tools are approved.
