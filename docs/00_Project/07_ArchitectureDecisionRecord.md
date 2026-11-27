# Business Architecture Decision Record

| Field | Value |
|---|---|
| Phase | NDS Phase 3 — Business Architecture Design |
| Status | Approved architecture baseline |
| Decision authority | Nexovant Solutions Product Architecture |
| Decision date | 2026-11-23 |
| Change control | Superseding approved decision required |

This record freezes the business architecture used by future module specifications. It contains no implementation design. Technical realization remains subject to Clean Architecture, security, privacy, and deployment decisions.

## BA-001 — Multi-tenant SaaS product model

### Context

Nexovant Insurance CRM must serve multiple independent insurance intermediaries with one maintainable product while preserving customer ownership, confidentiality, and commercial separation.

### Decision

Operate as a multi-tenant SaaS product. One tenant represents one contracted, accountable customer organization. Tenant business data and configuration are exclusive to that tenant. The baseline commercial model is a shared product and release train with strict logical isolation; physical deployment/storage choices remain a later technical decision.

### Consequences

- Every future module declares tenant ownership and validates all processing within one tenant context.
- Imports, exports, files, reports, caches, analytics, support, and background work follow the same isolation requirement.
- Customer-specific code forks are prohibited.
- Dedicated enterprise isolation may be evaluated later but cannot change business ownership semantics.
- Cross-tenant collaboration is outside the baseline and requires a new decision.

### Alternatives considered

- **Single-tenant product installations:** rejected as the default because they fragment operations, upgrades, and product governance.
- **One tenant per branch:** rejected because branches belong to one accountable customer and require tenant-wide oversight.
- **Cross-customer shared business network:** rejected because it conflicts with baseline confidentiality and ownership expectations.

## BA-002 — Baseline business role model

### Context

Future modules require stable responsibility categories before detailed permissions can be designed. Job titles vary by customer, and unrestricted administrator roles create unacceptable ambiguity.

### Decision

Adopt six baseline business roles: Platform Super Admin, Tenant Admin, Branch Manager, Executive, Agent, and Viewer. Roles express responsibility and scope, not authentication technology. Platform operations and tenant business responsibilities remain separate; Tenant Admin is not an unrestricted business super-user.

### Consequences

- Module specifications map business permissions and segregation-of-duty rules to these responsibility categories.
- Role assignment always includes a tenant or platform scope and, where applicable, branch scope.
- Sensitive approvals may require additional module-specific permission distinctions without redefining the baseline roles.
- Routine Platform Super Admin access to tenant business content is prohibited.

### Alternatives considered

- **One generic administrator and one user role:** rejected because it cannot represent branch management, executive oversight, or separation of platform/tenant responsibility.
- **Fully tenant-defined roles from the beginning:** rejected because it prevents consistent governance and makes support and audit semantics unpredictable.
- **Job-title-based roles:** rejected because titles are inconsistent across organizations and jurisdictions.

## BA-003 — Tenant branch model

### Context

Target customers may operate multiple branches and need local accountability plus tenant-wide oversight. Deep organizational hierarchies would introduce complexity before a validated need exists.

### Decision

Each tenant has one or more branches, with one designated head-office branch. The baseline is a flat branch structure. Records remain tenant-owned and may carry one accountable branch and approved assignment/collaboration context. Branch closure or reassignment preserves history.

### Consequences

- Branch is a stewardship, workload, visibility, and reporting dimension, not a separate data owner.
- Tenant-wide roles can receive governed cross-branch oversight.
- Branch-scoped roles remain limited to assigned scope unless an approved rule permits collaboration.
- Regional or nested hierarchy requires a superseding or extending decision.

### Alternatives considered

- **No branch concept:** rejected because it cannot support the target multi-branch operating model.
- **Branch as tenant:** rejected because it fragments customer ownership and tenant-wide oversight.
- **Unlimited hierarchy:** deferred because its reporting, reassignment, and visibility complexity is not yet justified.

## BA-004 — Tenant ownership with module stewardship

### Context

Party, vehicle, policy, financial, commission, renewal, activity, document, claim, and reporting information overlap. Without explicit ownership, modules may duplicate facts, bypass controls, or become competing sources of truth.

### Decision

The tenant owns its business data. Each module is the authoritative steward of the meaning and lifecycle assigned in `04_DataOwnershipModel.md`. Branches and agents are accountable stewards, not owners. Insurers and official registries may remain source authorities for facts they issue. Reports and dashboards are derived views, not source modules.

### Consequences

- Cross-module links do not transfer ownership.
- One module cannot silently update another module's authoritative facts.
- Source authority and correction processes must be documented per module.
- Retention and visibility follow the strictest applicable source, classification, legal, and contractual rule.
- Tenant merger, split, or cross-tenant data transfer needs a dedicated legal and architecture decision.

### Alternatives considered

- **Branch ownership:** rejected because it conflicts with the tenant's legal/commercial boundary and complicates reassignment.
- **Shared ownership across modules:** rejected because it creates ambiguous lifecycle responsibility.
- **Reporting warehouse as source of truth:** rejected because derived analytics must not redefine operational facts.

## BA-005 — Layered master data governance

### Context

The product needs consistent insurance, geographic, vehicle, party, document, financial, commission, and claim vocabulary while supporting different markets and tenant practices.

### Decision

Use four governance classes: Platform-fixed, Platform-curated, Tenant-configurable, and Module-fixed. Platform semantics remain stable; curated catalogs allow tenant selection and controlled additions; tenant values operate within defined boundaries; workflow semantics remain governed by their module.

### Consequences

- Tenants can adapt relevant vocabulary without redefining platform meaning or affecting another tenant.
- Historical references survive label changes and retirement.
- Every value has an owner, definition, lifecycle, provenance, and usage scope.
- Transactional data and technical UI values are excluded from master data.
- External catalogs require licensing, refresh, correction, and failure governance.

### Alternatives considered

- **All values fixed by Nexovant:** rejected because markets, insurers, and tenant practices legitimately differ.
- **All values tenant-defined:** rejected because it prevents consistent reporting, integration, and product behavior.
- **Uncontrolled free text:** rejected because it produces poor quality and unusable cross-module meaning.

## BA-006 — Dependency-led module sequence

### Context

Building modules in visual or sales-demo order would cause duplicate identity, unstable policy ownership, unreliable financial definitions, and dashboards over ungoverned data.

### Decision

Adopt this implementation sequence: Master Data, Party, Vehicle, Policy, Financial, Commission, Renewal, Activities, Documents, Claims, Reports, Dashboard. Each module passes the NDS feature gate and stabilizes required ownership and contracts before dependent work begins.

### Consequences

- Foundational vocabulary and identity precede complex workflows.
- Claims begins only after policy, activity, and document boundaries are established.
- Reports and dashboards derive from stable operational sources.
- Commercial pressure cannot by itself bypass dependency and governance gates.
- Parallel delivery is allowed only for proven independent scopes.

### Alternatives considered

- **Dashboard or reports first:** rejected because metrics would lack authoritative, quality-controlled sources.
- **Claims before document/activity governance:** rejected because sensitive evidence and follow-up would lack required controls.
- **All modules in parallel:** rejected because unresolved shared concepts would create incompatible models and rework.

## Decision enforcement

- Future module specifications must cite the applicable BA decision identifiers.
- A conflicting requirement pauses module design until this record is amended or superseded.
- Implementation detail cannot reinterpret these business boundaries implicitly.
- Product Governance reviews this record when entering a new jurisdiction, customer segment, insurance line, or enterprise tenancy tier.
