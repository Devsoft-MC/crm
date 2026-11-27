# API Response Standards

## Successful response

Use `ApiResponse<T>` for successful non-paged payloads.

```json
{
  "succeeded": true,
  "data": {},
  "message": null,
  "errors": null
}
```

- `succeeded` is `true` for successful responses.
- `data` contains the documented contract.
- `message` is optional, user-safe, and must not be required for client logic.
- `errors` is absent or null on success.

## Paged response

Use `PagedResponse<T>` for page-number pagination.

```json
{
  "items": [],
  "pageNumber": 1,
  "pageSize": 25,
  "totalCount": 0,
  "totalPages": 0,
  "hasPreviousPage": false,
  "hasNextPage": false
}
```

Counts describe the filtered result set. Pagination metadata must be internally consistent and computed by the server.

## Problem Details

General errors use `application/problem+json` and RFC 7807 fields.

```json
{
  "type": "https://docs.example.invalid/problems/problem-code",
  "title": "A concise error title",
  "status": 409,
  "detail": "A safe, actionable explanation.",
  "instance": "/api/v1/resources/identifier",
  "traceId": "support-safe-correlation-id",
  "code": "stable_problem_code"
}
```

- `type` identifies documented problem semantics; do not use an unstable source-code link.
- `title` is stable and concise.
- `status` matches the HTTP response status.
- `detail` contains no secrets or diagnostics.
- `instance` identifies the request, not internal infrastructure.
- `traceId` correlates client reports with structured logs.
- `code`, when present, is stable for client decisions.

## Validation errors

Validation failures use `ValidationErrorResponse`:

```json
{
  "title": "One or more validation errors occurred.",
  "status": 400,
  "errors": {
    "fieldName": [
      "A user-safe validation message."
    ]
  },
  "traceId": "support-safe-correlation-id"
}
```

Field keys use request-contract property paths. Messages may be localized, so clients must not parse them as codes. When client behavior depends on a validation category, extend the approved contract with stable codes through a versioned decision.

## Serialization rules

- JSON properties use `camelCase`.
- Omit transport fields only according to one solution-wide serializer policy.
- Use ISO 8601 UTC instants and explicit date-only formats.
- Serialize enums according to the approved contract; never leak numeric enum ordinals unintentionally.
- Decimal values retain documented precision; money requires an accompanying or implied approved currency rule.
- Empty collections are `[]`, not `null`, unless null has distinct documented meaning.
