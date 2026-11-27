# Product Principles

## Engineering principles

1. **Specification before implementation.** Approved intent and acceptance criteria precede code.
2. **Business language is authoritative.** Names in code, APIs, data, tests, and UI must use the terminology established in the approved module specification.
3. **Clean boundaries over convenience.** Dependencies point inward and transport, persistence, and UI concerns do not leak into the domain.
4. **Secure and private by design.** Collect the minimum data needed, protect it throughout its lifecycle, and never expose secrets or sensitive details in logs or errors.
5. **Compatibility is deliberate.** Public contracts and persisted data change through an explicit versioning and migration plan.
6. **Observable operations.** Failures must be diagnosable through structured logs, health signals, correlation identifiers, and documented operational behavior.
7. **Automated quality gates.** Build, tests, analyzers, and required reviews must pass before merge.
8. **Small, reversible changes.** Prefer cohesive increments that can be reviewed and safely rolled back.
9. **One source of truth.** Avoid duplicated rules and undocumented conventions.
10. **No speculative implementation.** Do not create entities, tables, endpoints, abstractions, or infrastructure for unapproved requirements.

## Feature readiness rule

No feature may be implemented unless:

- Module documentation exists.
- Business rules are approved.
- The table registry is updated, including an explicit `Not applicable` entry when no table is needed.
- The decision log is updated when architecture changes.
- The root README is updated when project structure changes.

The pull request author must provide evidence for each applicable condition. Reviewers must reject work that bypasses this gate.

## Definition of done

A change is done only when implementation, tests, security and operational considerations, applicable registries, module version history, and user-facing or engineering documentation agree.
