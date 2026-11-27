# Table Registry

This registry tracks approved application-owned tables and records the separately documented server inventory below. Assign ownership and approve the database design before registering an application mapping or migration.

## Status values

`Placeholder`, `Planned`, `Approved`, `Created`, `Deprecated`, `Removed`, `Not applicable`

| Module | Table Name | Purpose | Status | Created Version | Modified Version | Remarks |
|---|---|---|---|---|---|---|
| _Placeholder_ | _Placeholder_ | _Placeholder_ | Placeholder | _Placeholder_ | _Placeholder_ | _Placeholder_ |
| Policy | `policy` | Record issued policies with customer, vehicle, and optional quote links | Approved | Existing server baseline | 2026-11-27 | Optional-quote schema deployed to the VPS. Application adoption is pending. See [Policy](../01_Modules/Policy.md#6-database-tables). |

## Documented server inventory

Source: *Nexovant Insurance CRM - Environment Details*. All 21 names below are reported for `nexovant_insurance`. PostgreSQL schema names, table definitions, and live server status remain unverified. Application ownership and adoption are pending. The identifiers are transcribed as supplied, including names that differ from the repository's naming standards.

| # | Reported table |
|---:|---|
| 1 | `tenant` |
| 2 | `branch` |
| 3 | `role` |
| 4 | `users` |
| 5 | `rolepermission` |
| 6 | `insurancecompany` |
| 7 | `insurancetype` |
| 8 | `insuranceproduct` |
| 9 | `customercategory` |
| 10 | `party` |
| 11 | `partycontact` |
| 12 | `vehicle` |
| 13 | `quote` |
| 14 | `policy` |
| 15 | `renewalopportunity` |
| 16 | `activity` |
| 17 | `financialtransaction` |
| 18 | `commission` |
| 19 | `documenttype` |
| 20 | `document` |
| 21 | `auditlog` |

The document lists five customer categories: Individual, Corporate, Fleet Owner, Dealer, and Referral Partner. Category IDs and seed rows have yet to be verified.

## Maintenance rules

- Use one row per physical application table; views and materialized views must be explicitly identified in remarks.
- Register a planned name before adding an EF Core mapping or migration.
- Use the owning module's released version for created and modified versions.
- Record renames and replacements; never erase history.
- When an approved module requires no data persistence, add a `Not applicable` row with the reason.
- A pull request that changes schema must update this registry and its module's Database Tables section.
