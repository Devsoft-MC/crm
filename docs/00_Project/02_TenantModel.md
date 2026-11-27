# Tenant Model

| Field | Value |
|---|---|
| Decision | Multi-tenant SaaS with strict tenant ownership and logical isolation |
| Status | Approved business architecture baseline |
| Owner | Nexovant Solutions Product Architecture |
| Effective date | 2026-11-23 |

## SaaS tenancy strategy

Nexovant Insurance CRM will operate as a multi-tenant SaaS product. A shared product and release train serves multiple independent customer organizations, while each tenant retains exclusive business ownership of its content and configuration.

The baseline service model is pooled SaaS with mandatory logical tenant isolation at every business boundary. The physical storage and deployment mechanism is deliberately not specified by this business architecture. A future dedicated deployment or stronger physical-isolation tier may be offered only through a separate commercial, security, operational, and technical decision; it must preserve the same tenant ownership semantics.

## Tenant definition

A **tenant** is one contracted customer organization operating within a single legally and commercially accountable Nexovant subscription boundary. It is the highest business-data ownership boundary in the application.

A tenant has:

- One commercial subscription and lifecycle.
- One accountable tenant administration boundary.
- One approved agency or brokerage operating profile.
- One or more branches.
- Tenant-governed configuration and master data.
- Exclusive ownership of its business records and derived outputs.
- A defined jurisdiction, retention policy, data residency position, and offboarding process before production use.

Separate legal entities should be separate tenants unless Product Governance, Legal, and Security approve a consolidated tenant arrangement with one accountable data controller and clearly documented visibility obligations.

## Branch model

A **branch** is an operational unit within exactly one tenant. It represents responsibility, workload, reporting, and visibility scope; it is not a separate SaaS tenant and does not legally own records independently of its tenant.

Baseline branch rules:

- Every tenant has at least one branch.
- One branch is designated as the head-office branch for coordination and default ownership.
- The initial model is a flat set of branches under the tenant; nested regional hierarchies are deferred until a validated need exists.
- A business record is tenant-owned and may carry one accountable branch plus approved collaboration or assignment context.
- Moving accountability between branches does not transfer tenant ownership and must preserve history.
- Tenant-wide roles may view governed information across branches; branch-scoped roles operate only within assigned branch scope unless an approved collaboration rule applies.
- Closing a branch requires reassignment, retention, and reporting treatment; it must not orphan or silently delete tenant records.

## Tenant and branch hierarchy

```mermaid
flowchart TD
    P[Nexovant SaaS Platform]
    R[Platform-governed reference data]
    TA[Tenant A — customer organization]
    TB[Tenant B — customer organization]
    A1[Tenant A — head-office branch]
    A2[Tenant A — branch]
    B1[Tenant B — head-office branch]
    AD[Tenant A business data]
    BD[Tenant B business data]

    P --> R
    P --> TA
    P --> TB
    TA --> A1
    TA --> A2
    TB --> B1
    TA --> AD
    TB --> BD
    TA -. may consume .-> R
    TB -. may consume .-> R
    AD ~~~ BD
```

The separation between Tenant A and Tenant B is absolute. Platform reference data may be consumed by both but does not grant either tenant ownership of another tenant's configuration or business data.

## Data classification by ownership boundary

| Data class | Business owner | Visibility baseline | Examples at architecture level |
|---|---|---|---|
| Platform reference | Nexovant platform governance | All eligible tenants, read according to product rules | Countries, standard classifications, supported currencies |
| Tenant configuration | Tenant | Tenant administrators and governed consumers | Tenant terminology, enabled options, tenant-managed lookups |
| Tenant business data | Tenant | Authorized tenant roles only | Party, policy, financial, commission, claim, document, and activity information |
| Branch accountability metadata | Tenant | Branch scope plus authorized tenant-wide oversight | Accountable branch, branch assignment, branch performance attribution |
| Platform operations metadata | Nexovant | Authorized platform operations | Subscription state, service health, operational audit context |
| Aggregated product analytics | Nexovant only under approved terms | No tenant-identifiable disclosure | De-identified service and product improvement measures |

## Data isolation rules

- Every tenant-owned operation and result is evaluated within one explicit tenant context.
- Tenant context cannot be selected from untrusted business input without independent validation.
- Queries, background work, imports, exports, reports, search, caches, files, logs, and analytics must preserve tenant isolation.
- A branch filter never replaces the tenant boundary.
- Tenant identifiers and branch identifiers are not evidence of permission by themselves.
- Tenant data must not appear in another tenant's results, counts, suggestions, errors, logs, exports, or derived analytics.
- Shared reference data is read-only to tenants unless an approved tenant-extension model explicitly permits local values.
- Backups, support tooling, observability, and non-production processes are subject to the same confidentiality obligations.

## Ownership rules

- The tenant owns business content created, received, or maintained for its operations, subject to contract and applicable law.
- Nexovant is the service operator and custodian; it does not become the business owner of tenant content.
- Branches steward tenant data but do not create separate legal ownership.
- Derived reports and dashboards remain tenant-owned when produced from tenant business data.
- Platform reference definitions remain platform-governed; tenant-specific extensions remain tenant-owned.
- Data received from insurers or other parties retains its contractual and legal restrictions even when stored for tenant operations.

## Cross-tenant restrictions

The following are prohibited by default:

- Viewing, searching, exporting, linking, copying, comparing, or changing another tenant's business data.
- Creating a business relationship directly between records owned by different tenants.
- Sharing tenant-configured master data with another tenant without a formal platform-governance process.
- Using one tenant's data to populate another tenant's experience.
- Routine platform-staff access to tenant business content.
- Cross-tenant aggregate reporting that permits re-identification or commercial inference.

Legally required or customer-approved support access must use a separately governed, time-bound, auditable break-glass process. This statement defines the business control only; it does not design authentication or authorization.

## Tenant lifecycle

| Stage | Business requirement |
|---|---|
| Qualification | Confirm legal customer, operating profile, jurisdiction, data obligations, and accountable contacts |
| Provisioning | Establish tenant identity, head-office branch, governance owners, and approved baseline configuration |
| Operation | Enforce isolation, track administrative changes, support branch changes, and apply retention policy |
| Suspension | Stop new business activity while preserving contracted access, legal holds, and recoverability as approved |
| Offboarding | Provide approved export, revoke operational access, satisfy retention/legal hold, and schedule verified deletion |
| Deletion | Remove tenant-identifiable content only after contractual, legal, backup, and audit obligations are met |

## Assumptions

- One tenant represents one accountable customer organization and contract boundary.
- Most target customers operate a manageable number of branches with a flat hierarchy.
- Tenant-wide oversight is required, but routine agents generally work within assigned branch scope.
- The first product release does not require record sharing between separate tenants.
- Geographic deployment, physical data isolation, and residency tiers remain technical/commercial decisions after market selection.
- Jurisdiction-specific retention and privacy periods will be configured through approved policy, not hard-coded into this business architecture.

## Consequences

- All future modules must declare tenant ownership and branch accountability semantics.
- Reports, imports, integrations, and background processes are tenant-bound capabilities, not exceptions.
- Cross-tenant collaboration would be a new product capability requiring a dedicated architecture and legal decision.
- Module specifications cannot redefine tenant or branch ownership independently.
