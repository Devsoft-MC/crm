# Test Checklist

Use this checklist for every implementation pull request. Mark non-applicable items with a reason; do not delete them.

## Traceability

- [ ] Approved module specification and business-rule identifiers are linked.
- [ ] Acceptance criteria map to automated tests or an explicit approved manual verification.
- [ ] Module version history is updated.

## Unit and application behavior

- [ ] Happy path, rejection path, boundary values, null/empty behavior, and state transitions are covered.
- [ ] Invariants are tested at the domain boundary.
- [ ] Cancellation, retries, time, and external failures are tested where relevant.
- [ ] Tests are deterministic, isolated, and parallel-safe.

## Database and infrastructure

- [ ] Table registry and mappings match the approved design.
- [ ] Constraints, precision, lengths, indexes, concurrency, and delete behavior are tested against PostgreSQL.
- [ ] Migration SQL, forward deployment, compatibility window, backfill, and recovery path are verified.
- [ ] Integration tests do not depend on developer-specific state or credentials.

## API

- [ ] Route, method, version, content type, headers, and OpenAPI contract are verified.
- [ ] Success, validation, not-found, conflict, authorization intent, rate, and unexpected-error contracts are covered as applicable.
- [ ] Pagination, filtering, sorting, and searching limits and deterministic behavior are tested.
- [ ] Responses and logs reveal no secrets, personal data, stack traces, or infrastructure details.
- [ ] Compatibility tests cover existing supported clients when contracts change.

## UI and accessibility

- [ ] Loading, empty, success, validation, and unexpected-error states are tested.
- [ ] Keyboard navigation, focus management, labels, announcements, contrast, zoom, and responsive layout are reviewed.
- [ ] Duplicate submission, navigation with unsaved work, reconnect/offline behavior, and stale state are tested where relevant.
- [ ] Supported browsers/devices are covered according to the release plan.

## Security and operations

- [ ] Authentication/authorization behavior is tested when such infrastructure is approved and present.
- [ ] Input abuse, injection, over-posting, data exposure, and privilege-boundary risks are addressed.
- [ ] Structured logs, trace identifiers, metrics, alerts, and health behavior are verified as applicable.
- [ ] Performance, load, resilience, timeout, retry, and recovery evidence meets defined thresholds.

## Delivery

- [ ] Release build completes with zero warnings and errors.
- [ ] All automated tests pass without retries used to hide failures.
- [ ] Publish/container artifacts are produced and smoke tested.
- [ ] Environment configuration, secrets, deployment, rollback, and documentation changes are reviewed.
- [ ] No speculative code, disabled tests, or untracked follow-up work remains.
