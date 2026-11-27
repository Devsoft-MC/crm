# Data Ownership Model

| Field | Value |
|---|---|
| Decision | Tenant ownership with module stewardship and branch accountability |
| Status | Approved business architecture baseline |
| Owner | Nexovant Solutions Product Architecture |
| Effective date | 2026-11-23 |

## Ownership principles

- The tenant owns all tenant business data and tenant-specific derived outputs.
- A module is the authoritative steward of the meaning, lifecycle, quality rules, and changes for its information.
- A branch is an accountable operational scope, not a separate owner.
- Platform-governed reference data is owned by Nexovant platform governance; tenant-created extensions are tenant-owned.
- Linking information across modules does not transfer ownership or permit one module to silently redefine another module's data.
- Reports and dashboards consume governed information but do not become alternative systems of record.
- Retention is driven by contract, jurisdiction, business need, legal hold, privacy, and source obligations; this architecture does not prescribe universal periods.

## Ownership dimensions

| Dimension | Meaning |
|---|---|
| Legal/business owner | Organization accountable for the content and its permitted use |
| Module steward | Domain boundary responsible for definition, lifecycle, and quality |
| Accountable branch | Operational unit responsible for current servicing or follow-up |
| Record custodian | SaaS operator protecting availability, isolation, backup, and approved processing |
| Source authority | External or internal party whose supplied fact remains authoritative for a specific purpose |

Nexovant is the custodian of tenant content, not its business owner. An insurer may remain the source authority for issued-policy or claim decisions even when a tenant stores a servicing record.

## Ownership matrix

| Module | Business owner | Module stewardship and scope | Visibility baseline | Retention considerations |
|---|---|---|---|---|
| Party | Tenant | Authoritative tenant relationship identity, contact context, classifications, and approved relationships; does not claim ownership of a real person or organization | Assigned branch/agent for operational detail; authorized tenant-wide roles for governance and deduplication | Relationship lifecycle, consent or lawful basis, inactivity, statutory obligations, disputes, privacy requests, and legal hold |
| Vehicle | Tenant | Tenant-maintained insured-asset context used by approved policy and claim coordination; official registries remain external source authorities | Operational roles with a valid relationship/policy purpose; tenant-wide oversight as governed | Active relationship/policy/claim dependencies, evidentiary need, privacy classification, and correction obligations |
| Policy | Tenant | Servicing representation of policy lifecycle and insurer-supplied facts; insurer remains source authority for issued terms | Assigned operational scope; managers/executives receive governed detail or summaries | Contract term, endorsements, renewals, disputes, regulatory evidence, claim dependencies, and legal hold |
| Financial | Tenant | Operational premium-related obligation, receipt, balance, and reconciliation context within product scope; not a general ledger | Need-to-know operational and management roles; sensitive detail restricted | Financial-record law, reconciliation completion, disputes, audit, tax implications, payment-data restrictions, and legal hold |
| Commission | Tenant | Expected and received commission context, allocation, statement reconciliation, and exceptions | Agents see permitted own/assigned context; finance/management see governed branch or tenant scope | Contractual settlement, disputes, tax/accounting evidence, corrections, and audit obligations |
| Renewal | Tenant | Renewal obligation, responsibility, progress, outcome, and exception context derived from policy servicing | Assigned agents and branches; managers/executives receive governed oversight | Source policy dependency, completed/declined outcome evidence, communication obligations, and legal hold |
| Activity | Tenant | Work, communication outcome, reminder, assignment, and service-history context | Participants, assigned operational scope, and authorized oversight; sensitive notes further restricted | Business relevance, linked-record retention, communications law, employee/customer privacy, and legal hold |
| Document | Tenant | Managed content, classification, version, provenance, access sensitivity, and retention instruction; linked module retains ownership of the business meaning | Explicit need-to-know based on classification, linked record, branch, and role | Inherit the longest applicable linked obligation; document type policy, legal hold, version provenance, secure disposal, and source rights |
| Claim | Tenant | Intermediary coordination record, communications, documents, and follow-up; insurer remains authority for adjudication, reserves, liability, and settlement | Assigned claim/service staff and managers; sensitive detail minimized for executive reporting | Claim closure, limitation periods, disputes, insurer requirements, medical/sensitive data, legal hold, and secure disposal |
| Report | Tenant when derived from tenant data; Nexovant for de-identified platform analytics under approved terms | Governed representation of source-module data, calculation definitions, reporting period, and provenance | Same as or narrower than the most sensitive source; aggregation does not automatically widen access | Reproducibility, period close, export copies, source retention, confidentiality, and deletion propagation |

## Visibility model

```mermaid
flowchart LR
    O[Tenant ownership]
    M[Module stewardship]
    B[Accountable branch]
    A[Assigned business responsibility]
    C[Classification and purpose]
    V[Permitted visibility]

    O --> V
    M --> V
    B --> V
    A --> V
    C --> V
```

Visibility is the intersection of tenant boundary, module responsibility, branch scope, assignment, classification, and valid business purpose. No single dimension grants access on its own.

## Cross-module rules

- Party supplies relationship context; other modules reference that context and must not maintain a competing party identity.
- Vehicle supplies approved vehicle context; Policy and Claim do not silently overwrite it.
- Policy supplies the servicing lifecycle used by Renewal, Commission, Financial, Claim, Report, and Dashboard.
- Financial and Commission are distinct: premium-related financial context does not define commission entitlement, and commission data does not replace financial reconciliation.
- Renewal manages future and current renewal work without altering historical policy facts.
- Activity and Document provide shared operational evidence while retaining links to the owning business context.
- Claim records coordination and evidence but cannot represent carrier adjudication as a tenant decision.
- Report and Dashboard are read models derived from authoritative modules and must expose definition, freshness, and scope.

## Retention governance

Each module specification must classify its information and define:

- Retention trigger and approved period by jurisdiction and tenant policy.
- Legal-hold behavior and accountable release authority.
- Dependencies that prevent deletion or require anonymization.
- Treatment in exports, reports, caches, backups, and derived data.
- Source-authority correction and dispute handling.
- Secure disposal evidence and exception management.

Where obligations conflict, Legal, Privacy, Security, and Product Governance must approve the controlling rule. Longer retention is not automatically safer.

## Ownership changes

- Branch reassignment changes stewardship, not tenant ownership.
- Agent reassignment must preserve prior responsibility history.
- Module transfers or mergers require an architecture decision and a migration of definitions, history, retention, and reporting ownership.
- Tenant mergers, splits, or cross-tenant transfers are outside the baseline model and require a dedicated legal and architecture decision.
