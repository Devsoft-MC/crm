# Mobile Guidelines

These guidelines apply to a future .NET MAUI application. No mobile project or screen is approved by this document.

## Architecture

- Consume the versioned API through client abstractions; never connect directly to PostgreSQL.
- Keep generated or hand-written API contracts separate from view models and local storage models.
- Put shared transport-neutral contracts in the approved Shared boundary only when ownership and compatibility are clear.
- Treat the device as an untrusted environment; never embed server secrets.

## Interaction

- Follow platform navigation, back behavior, safe areas, keyboard, and accessibility conventions.
- Design for touch with adequate targets and spacing.
- Keep primary actions reachable and prevent accidental destructive gestures.
- Support dynamic type, screen readers, orientation changes, and reduced motion.

## Network and offline behavior

- Assume intermittent connectivity, latency, retries, and app suspension.
- Document per screen whether it is online-only, cached read-only, queued, or conflict-aware.
- Never silently retry a non-idempotent operation.
- Display synchronization state and allow safe recovery from partial failure.
- Encrypt approved local data, minimize retention, and define logout/device-loss cleanup behavior before storing sensitive data.

## Lifecycle and performance

- Cancel obsolete work when views disappear and restore state after process recreation where appropriate.
- Avoid blocking the UI thread.
- Measure startup, navigation, memory, battery, and network behavior on supported devices.
- Define minimum OS versions and test real devices before release.

## Distribution

Signing, store identities, privacy declarations, permissions, telemetry, crash reporting, versioning, staged rollout, and rollback require a dedicated approved mobile release plan.
