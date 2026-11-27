# Policy
| Field | Value |
|---|---|
| Document version | 0.0.0 |
| Status | Placeholder — not approved |
| Product owner | Unassigned |
| Technical owner | Unassigned |
| Last updated | 2026-11-23 |
| Approval reference | None |

The optional-quote database change below is approved and deployed. Complete the remaining sections using `ModuleTemplate.md` before approving the full module and implementing policy saving.

## 1. Module Overview

_Not specified. No implementation is authorized._

## 2. Purpose

_Not specified. No implementation is authorized._

## 3. Scope

_Not specified. No implementation is authorized._

## 4. Business Rules

### Direct issuance and optional quotes

- A policy may be issued with or without a CRM quote. On direct issuance, leave the quote link empty.
- Every policy identifies the customer and vehicle at issuance. When a quote is selected, the policy customer and vehicle must agree with that quote.
- After the insurer issues the policy, the agent uploads the PDF and confirms the customer, vehicle, and policy details before saving. The import must respect the signed-in user's tenant and branch access.

## 5. Dependencies

_Not specified. No implementation is authorized._

## 6. Database Tables

The existing `policy` table requires `partyid` and `vehicleid` foreign keys and allows a nullable `quoteid`. The quote foreign key remains in place, and a composite foreign key enforces matching customer and vehicle when a quote is linked. The table count stays at 21. The application must validate that the selected customer and vehicle belong together and fall within the user's authorized tenant and branch.

The [baseline SQL migration](../../sql/09_OptionalPolicyQuote.sql) backfills existing policies from their linked quotes and rejects conflicting vehicle ownership before enforcing the new links. The migration was tested locally with synthetic data and applied to the VPS on 2026-11-27. Live verification confirmed the column nullability, all four policy-link foreign keys, and the 21-table inventory. There were no existing policy or quote rows to backfill on the VPS.

The pre-migration archive is stored on the VPS at `/opt/nexovant/insurance-crm/sql/pre-optional-policy-quote.H1NFw8.dump`. It was verified by reading the archive with `pg_restore`. Prefer a forward fix after new data is written. Restoring the old non-null constraint requires resolving direct-issue rows first, and restoring the snapshot requires preserving any subsequent writes.

## 7. Domain Entities

_Not specified. No implementation is authorized._

## 8. Commands

_Not specified. No implementation is authorized._

## 9. Queries

_Not specified. No implementation is authorized._

## 10. APIs

_Not specified. No implementation is authorized._

## 11. Mobile Screens

_Not specified. No implementation is authorized._

## 12. Web Screens

_Not specified. No implementation is authorized._

## 13. Validation Rules

_Not specified. No implementation is authorized._

## 14. Reports

_Not specified. No implementation is authorized._

## 15. Permissions

_Not specified. No implementation is authorized._

## 16. Future Enhancements

_Not specified. No implementation is authorized._

## 17. Acceptance Criteria

- A directly issued policy can be saved against a confirmed customer and vehicle with an empty quote link.
- A quoted policy retains its quote link and cannot link to a quote for a different customer or vehicle.
- Existing policies retain their quote links and are backfilled with the customer and vehicle from the original quote.

## 18. Version History

| Version | Date | Description | Author | Approval reference |
|---|---|---|---|---|
| 0.0.0 | 2026-11-23 | Documentation location reserved; no scope approved. | Nexovant Solutions Architecture | None |
