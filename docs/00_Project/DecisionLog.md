# Architecture Decision Log

Record decisions that change system structure, dependency direction, technology, public contracts, data strategy, security posture, or operational characteristics. Use one row per decision and keep rejected or superseded decisions for history.

## Status values

`Proposed`, `Approved`, `Rejected`, `Superseded`, `Deprecated`

## Decision register

| Decision ID | Title | Description | Reason | Approved By | Date | Status | Impact |
|---|---|---|---|---|---|---|---|
| ADR-0001 | Multi-tenant SaaS product model | Adopt one tenant per contracted customer organization with exclusive tenant ownership and strict logical isolation. See BA-001 in `07_ArchitectureDecisionRecord.md`. | Support multiple independent customers on one governed product without weakening confidentiality or ownership. | Nexovant Solutions Product Architecture | 2026-11-23 | Approved | Every module, background process, integration, report, export, support process, and future technical design must preserve tenant context. |
| ADR-0002 | Baseline business role model | Adopt Platform Super Admin, Tenant Admin, Branch Manager, Executive, Agent, and Viewer as responsibility categories. See BA-002. | Establish stable business responsibility before module permissions while separating platform and tenant operations. | Nexovant Solutions Product Architecture | 2026-11-23 | Approved | Module permission design, branch scope, segregation of duties, and support governance. |
| ADR-0003 | Flat tenant branch model | Require one or more branches per tenant, one designated head-office branch, and a flat initial hierarchy. See BA-003. | Provide local accountability and tenant-wide oversight without premature hierarchy complexity. | Nexovant Solutions Product Architecture | 2026-11-23 | Approved | Ownership, assignment, visibility, reporting, branch closure, and future hierarchy decisions. |
| ADR-0004 | Tenant ownership with module stewardship | Tenant owns business data; modules govern assigned meaning/lifecycle; branches and agents are stewards; reports are derived. See BA-004. | Prevent duplicate sources of truth and ambiguous cross-module responsibility. | Nexovant Solutions Product Architecture | 2026-11-23 | Approved | All module boundaries, retention, source authority, cross-module changes, and reporting. |
| ADR-0005 | Layered master data governance | Use Platform-fixed, Platform-curated, Tenant-configurable, and Module-fixed governance classes. See BA-005. | Balance consistent product semantics with legitimate market and tenant variation. | Nexovant Solutions Product Architecture | 2026-11-23 | Approved | Master-data ownership, lifecycle, tenant flexibility, localization, integration, and reporting. |
| ADR-0006 | Dependency-led module sequence | Sequence Master Data, Party, Vehicle, Policy, Financial, Commission, Renewal, Activities, Documents, Claims, Reports, and Dashboard. See BA-006. | Stabilize ownership and source data before dependent workflows and analytics. | Nexovant Solutions Product Architecture | 2026-11-23 | Approved | Product roadmap, module gates, team sequencing, dependency review, and release planning. |

| ADR-0007 | Optional quote for issued policies | Give policies their own customer and vehicle links and keep an optional quote link. See [Policy](../01_Modules/Policy.md#6-database-tables). | Support direct issuance and preserve the original quote where one exists. | User authorization in the project session | 2026-11-27 | Approved | Baseline SQL deployed to the VPS after local migration testing and backup verification. Policy application integration is pending. |

## Entry rules

- Allocate identifiers sequentially as `ADR-0001`, `ADR-0002`, and so on.
- Write the decision and alternatives before implementation begins.
- Use ISO 8601 dates.
- Link supporting analysis or pull requests from the description where useful.
- When superseding a decision, retain both entries and cross-reference their identifiers.
- Update affected standards and module documents in the same change as an approved decision.
