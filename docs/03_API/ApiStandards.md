# API Standards

## Scope

These standards govern future HTTP APIs. The current foundation contains no business controllers or endpoints. An API may be introduced only from an approved module specification and contract review.

## REST conventions

- Use HTTPS and JSON encoded as UTF-8.
- Place versioned resources beneath `/api/v{version}`.
- Use plural, lowercase, hyphen-separated resource nouns; do not put commands or implementation names in routes.
- Model relationships with shallow subresources only when ownership is unambiguous.
- Use `GET` for safe reads, `POST` for creation or non-idempotent domain operations, `PUT` for full idempotent replacement, `PATCH` for explicitly defined partial change, and `DELETE` for approved deletion semantics.
- Never use `GET` for state changes.
- Document idempotency, concurrency, retry, and side-effect behavior for every modifying operation.
- Use ISO 8601 UTC timestamps and invariant machine-readable values.
- Keep transport DTOs separate from domain and persistence models.

## Versioning

Follow `ApiVersioning.md`. Version 1 routes use `/api/v1`. Every controller must declare its supported version and use the shared versioned route convention.

## Response contract

- A successful single-object or collection response uses `ApiResponse<T>` unless an approved protocol or streaming exception applies.
- A paginated result uses `PagedResponse<T>`.
- `204 No Content` has no body or envelope.
- Contract property names use `camelCase` and remain stable within a major API version.
- Do not expose internal exception, type, stack, SQL, or infrastructure details.

See `ResponseStandards.md` for the canonical fields.

## Error contract

- Use RFC 7807 Problem Details for general errors.
- Validation failures use the standard `ValidationErrorResponse` field-error contract.
- Include a correlation or trace identifier safe for support use.
- Use stable machine-readable problem types or error codes; human messages may improve without changing the code.
- Log diagnostic details server-side and return only actionable, non-sensitive client information.

## HTTP status codes

| Code | Use |
|---|---|
| `200 OK` | Successful read or operation with a response body |
| `201 Created` | Resource created; include a valid `Location` header |
| `202 Accepted` | Asynchronous work accepted but not completed |
| `204 No Content` | Successful operation with no response body |
| `400 Bad Request` | Malformed input or request-level validation failure |
| `401 Unauthorized` | Authentication is required or invalid; use only after authentication exists |
| `403 Forbidden` | Authenticated caller lacks permission; use only after authorization exists |
| `404 Not Found` | Addressed resource is absent or intentionally concealed |
| `409 Conflict` | State, uniqueness, idempotency, or concurrency conflict |
| `412 Precondition Failed` | Conditional request precondition failed |
| `415 Unsupported Media Type` | Unsupported request representation |
| `422 Unprocessable Content` | Syntactically valid request violates approved semantic rules |
| `429 Too Many Requests` | Rate limit exceeded; include retry guidance where possible |
| `500 Internal Server Error` | Unexpected server failure |
| `503 Service Unavailable` | Temporary dependency or service unavailability |

Do not return `200` for errors.

## Pagination

- Use one-based `pageNumber` and positive `pageSize` parameters for conventional list endpoints.
- Define a conservative default and documented maximum page size in the module contract.
- Return `items`, `pageNumber`, `pageSize`, `totalCount`, `totalPages`, `hasPreviousPage`, and `hasNextPage`.
- Use deterministic ordering with a unique tie-breaker.
- Consider cursor pagination through an approved contract decision for high-volume or rapidly changing datasets.
- Reject invalid bounds with `400`; do not silently accept unlimited results.

## Filtering

- Use query parameters named after documented response fields or approved filter concepts.
- Combine separate filter parameters with logical AND unless the contract states otherwise.
- Represent multiple values consistently using repeated parameters or one documented delimiter strategy.
- Validate allowed fields, operators, formats, and maximum complexity.
- Do not expose raw SQL, dynamic expressions, or internal column names.

## Sorting

- Use `sort` with comma-separated public field names; prefix descending fields with `-`, for example `sort=-createdAt,name`.
- Publish an allowlist per endpoint and reject unsupported fields.
- Apply a stable default and append a unique tie-breaker.
- Do not map arbitrary input directly to ORM expressions without validated metadata.

## Searching

- Use `search` for an approved cross-field text query and dedicated parameters for exact filters.
- Document searched fields, matching behavior, case/accent rules, minimum length, and limits.
- Treat search text as untrusted input and enforce bounded execution.
- Do not promise fuzzy, full-text, or relevance-ranked behavior unless designed and tested explicitly.

## Contract review checklist

- Approved module rule and acceptance criterion are linked.
- Route, method, version, request, response, errors, authorization intent, idempotency, concurrency, pagination, and rate behavior are documented.
- OpenAPI output and contract tests match the documentation.
- Logging and metrics do not expose sensitive data.
