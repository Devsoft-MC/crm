# API Versioning

## Strategy

Use URL-segment major versioning: `/api/v1`, `/api/v2`, and so on. Minor, additive contract evolution remains within the current major version and is tracked through release notes and module version history.

## What requires a new major version

- Removing or renaming a route, field, status, or supported value.
- Changing a field's meaning, type, format, nullability, or validation incompatibly.
- Making an optional input required.
- Changing pagination, filtering, sorting, or error semantics incompatibly.
- Changing idempotency, authorization expectations, or externally observable workflow behavior incompatibly.

Additive optional fields, new endpoints, and new optional inputs normally do not require a major version, but still require contract review and tests.

## Implementation rules

- Every future controller explicitly declares its API version.
- Route templates use `api/v{version:apiVersion}` and never hard-code an unversioned business route.
- OpenAPI documents are generated per supported major version.
- The default version may improve developer ergonomics but clients must send an explicit versioned URL.
- Do not version through assembly names, namespaces alone, or undocumented headers.

## Lifecycle

1. Record the breaking-change rationale and alternatives in the decision log.
2. Define the new contract and migration guidance before implementation.
3. Run old and new versions side by side for an approved support window.
4. Publish deprecation and retirement dates through documented client channels.
5. Add deprecation response headers where supported and monitor remaining usage.
6. Remove an old version only after approval, client migration evidence, and a rollback plan.

Version retirement is a product and operational decision, not a cleanup task.
