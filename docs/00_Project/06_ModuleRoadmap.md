# Module Roadmap

| Field | Value |
|---|---|
| Decision | Twelve-stage dependency-led module sequence |
| Status | Approved business architecture baseline |
| Owner | Nexovant Solutions Product Architecture |
| Effective date | 2026-11-23 |

## Sequencing principles

- Sequence by stable ownership and dependency, not by screen visibility.
- Deliver the smallest approved vertical slice of one module before broadening it.
- Do not start a dependent module merely because its predecessor has begun; predecessor contracts and ownership must be proven stable.
- Cross-cutting modules such as Activities and Documents serve other modules without taking ownership of their business meaning.
- Reports and Dashboard follow trustworthy source data; they do not define source-module rules.
- A roadmap position is not approval to implement. Every module must complete `ModuleTemplate.md` and the NDS feature gate.

## Priority definitions

| Priority | Meaning |
|---|---|
| P0 — Enabling | Required to define shared vocabulary and prevent incompatible module foundations |
| P1 — Core | Establishes the minimum authoritative customer and insurance-servicing context |
| P2 — Operational | Adds revenue, retention, workload, and evidence capabilities after core ownership is stable |
| P3 — Service expansion | Extends the product into sensitive or dependency-heavy servicing domains |
| P4 — Insight | Derives governed analytics from proven operational sources |

## Dependency flow

```mermaid
flowchart LR
    MD[1. Master Data] --> PA[2. Party]
    PA --> VE[3. Vehicle]
    PA --> PO[4. Policy]
    VE --> PO
    PO --> FI[5. Financial]
    FI --> CO[6. Commission]
    PO --> RE[7. Renewal]
    RE --> AC[8. Activities]
    AC --> DO[9. Documents]
    DO --> CL[10. Claims]
    PO --> CL
    VE --> CL
    FI --> RP[11. Reports]
    CO --> RP
    RE --> RP
    AC --> RP
    DO --> RP
    CL --> RP
    RP --> DA[12. Dashboard]
```

The flow shows the recommended release sequence and dominant dependencies, not direct technical references between modules.

## Roadmap

### 1. Master Data

**Purpose:** Establish governed vocabulary, canonical catalogs, tenant selection, and tenant-configurable classifications required by all later modules.

**Dependencies:** Approved tenant, branch, role, ownership, and master-data governance decisions.

**Key risks:** Over-configuration, inconsistent tenant semantics, premature catalog breadth, regional data quality, historical meaning changes, and accidental treatment of transactional data as lookup data.

**Recommended priority:** **P0 — Enabling; sequence 1.** Begin with only the values required by the first approved Party and Vehicle slices.

### 2. Party

**Purpose:** Establish the tenant's authoritative relationship context for people and organizations without duplicating identity across modules.

**Dependencies:** Master Data, tenant/branch scope, role responsibilities, privacy and retention policy.

**Key risks:** Duplicates, incorrect merges, ambiguous relationships, personal-data overcollection, jurisdiction-specific identification, consent/lawful-basis confusion, and uncontrolled cross-branch visibility.

**Recommended priority:** **P1 — Core; sequence 2.** Stabilize identity, relationship ownership, deduplication governance, and privacy boundaries before dependent modules.

### 3. Vehicle

**Purpose:** Establish governed vehicle context used by policy servicing and later claim coordination.

**Dependencies:** Party, vehicle master data, jurisdiction reference, tenant and branch ownership.

**Key risks:** Market-specific registration formats, duplicate vehicles, changing ownership/use, inaccurate manufacturer/model catalogs, and treating the CRM as an official vehicle registry.

**Recommended priority:** **P1 — Core; sequence 3.** Limit the initial scope to verified attributes required for the first supported insurance scenario.

### 4. Policy

**Purpose:** Establish the tenant's authoritative servicing representation of insurer-issued policy information and lifecycle.

**Dependencies:** Party, applicable insured context such as Vehicle, insurers/products, policy classifications, tenant/branch responsibility.

**Key risks:** Confusing the CRM with the insurer's legal source of truth, insurer/product variation, endorsements and version history, lifecycle ambiguity, financial scope creep, and sensitive document dependence.

**Recommended priority:** **P1 — Core; sequence 4.** Freeze source-authority boundaries and a minimal, line-appropriate lifecycle before revenue or renewal modules.

### 5. Financial

**Purpose:** Track approved premium-related obligations, receipts, balances, and reconciliation context needed for intermediary operations.

**Dependencies:** Policy, Party, currencies, premium frequencies, approved financial classifications, data sensitivity policy.

**Key risks:** Expanding into general accounting or payment processing, currency/rounding ambiguity, reconciliation errors, payment-data exposure, reversals, and regulatory differences.

**Recommended priority:** **P2 — Operational; sequence 5.** Define a strict boundary from accounting and payment systems before any detailed specification.

### 6. Commission

**Purpose:** Track commission expectations, statements, allocations, reconciliation, and exceptions separately from premium financial records.

**Dependencies:** Policy, Financial context, insurers/products, commission master data, responsible parties/agents.

**Key risks:** Complex or changing commercial terms, retroactive adjustments, split entitlement, tax/accounting interpretation, conflicts of interest, and inappropriate visibility of compensation.

**Recommended priority:** **P2 — Operational; sequence 6.** Start only after policy and financial identifiers and reconciliation ownership are stable.

### 7. Renewal

**Purpose:** Govern renewal obligations, responsibility, timing, progress, outcome, and retention exceptions derived from policy servicing.

**Dependencies:** Policy lifecycle, Party, tenant/branch assignment, renewal outcomes, time-zone and reminder semantics.

**Key risks:** Incorrect dates, duplicate or missed obligations, policy lifecycle conflicts, unclear ownership, excessive notifications, and mistaking workflow progress for insurer confirmation.

**Recommended priority:** **P2 — Operational; sequence 7.** Define renewal state independently; integrate detailed activity execution after Activities is approved.

### 8. Activities

**Purpose:** Provide governed work, communication outcome, reminder, assignment, and follow-up context across approved modules.

**Dependencies:** Party and existing source modules, branch/role responsibility, time and priority master data.

**Key risks:** Becoming an unstructured catch-all, sensitive free text, unclear completion semantics, notification overload, duplicate workflows, and cross-module coupling.

**Recommended priority:** **P2 — Operational; sequence 8.** Establish narrow activity semantics and source-module ownership before broad integration.

### 9. Documents

**Purpose:** Govern business content classification, provenance, linkage, confidentiality, version history, retention instruction, and retrieval.

**Dependencies:** Party, Policy, Activities, document types/classification, ownership and retention policy; later modules integrate when approved.

**Key risks:** Sensitive-content exposure, malware, uncontrolled formats/size, retention conflicts, duplicate versions, weak provenance, storage cost, and links that outlive source records.

**Recommended priority:** **P2 — Operational; sequence 9.** Complete information-classification and retention decisions before content handling is specified.

### 10. Claims

**Purpose:** Support intermediary claim coordination, communications, evidence, follow-up, and service visibility while the insurer retains adjudication authority.

**Dependencies:** Party, Policy, Vehicle where applicable, Activities, Documents, insurers, claim classifications.

**Key risks:** Scope drift into adjudication/reserves/settlement, highly sensitive or medical data, legal deadlines, disputed facts, insurer-state mismatch, and broad internal visibility.

**Recommended priority:** **P3 — Service expansion; sequence 10.** Begin only after ownership, documents, activity audit, and insurer-source boundaries are proven.

### 11. Reports

**Purpose:** Deliver governed operational and management information with named definitions, provenance, scope, freshness, and reproducibility.

**Dependencies:** Stable source modules, data quality measures, role/branch visibility, reporting definitions, retention and export rules.

**Key risks:** Conflicting metric definitions, hidden data-quality defects, cross-tenant or cross-branch leakage, stale data, expensive unbounded analysis, and exported-data proliferation.

**Recommended priority:** **P4 — Insight; sequence 11.** Define reports only after source ownership and metrics are approved; operational source modules retain authority.

### 12. Dashboard

**Purpose:** Present prioritized, role-appropriate operational indicators and exceptions from approved reports and module summaries.

**Dependencies:** Reports, stable metrics, role model, branch scope, freshness and performance expectations.

**Key risks:** Vanity metrics, misleading aggregation, stale indicators, excessive personalization, sensitive-detail exposure, and dashboards driving undocumented business rules.

**Recommended priority:** **P4 — Insight; sequence 12.** Build last from validated decisions and measures, not as a parallel source of calculations.

## Stage gates between modules

Before the next dependent module begins:

- Ownership and source authority are approved.
- The current module's minimum vertical slice is accepted and operationally observable.
- Business vocabulary and master-data implications are stable.
- Retention, privacy, branch scope, and role responsibilities are documented.
- Known cross-module contracts are documented without leaking implementation.
- Test evidence demonstrates the source behavior relied upon by the dependent module.
- Module documentation, decision log, table registry, and roadmap impacts are current.

Parallel work is permitted only when teams can prove independent ownership and no unresolved dependency decision.
