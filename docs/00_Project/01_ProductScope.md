# Product Scope

| Field | Value |
|---|---|
| Phase | NDS Phase 3 — Business Architecture Design |
| Status | Approved business architecture baseline |
| Owner | Nexovant Solutions Product Architecture |
| Effective date | 2026-11-23 |
| Review trigger | Material change to target market, operating model, or product boundary |

## Executive recommendation

Nexovant Insurance CRM should be positioned as a **multi-tenant SaaS relationship and operations platform for insurance agencies and insurance brokerages**. It should support both operating profiles through configuration and terminology, while maintaining one product architecture.

It is not an insurer/carrier core platform. It does not replace underwriting, actuarial, rating, policy administration, claims adjudication, or statutory accounting systems. Where a customer or jurisdiction distinguishes an agency from a brokerage, the tenant's approved operating profile and terminology govern its workflows.

## Product vision

Enable insurance intermediaries to manage customer relationships and the operational lifecycle surrounding insurance business in one dependable, auditable workspace across branches, without forcing them to adopt carrier-scale core systems.

## Product goals

- Provide a consistent tenant-wide view of relationships, insured context, policies, renewals, service activity, documents, commissions, and claims coordination.
- Standardize multi-branch operating practices while preserving controlled branch accountability.
- Reduce missed renewals, fragmented records, duplicate follow-up, and manual reporting.
- Give managers and executives timely operational insight based on governed data.
- Support future web and mobile work through stable business boundaries.
- Allow each customer organization to govern its configurable master data without weakening platform-wide consistency or tenant isolation.

## Business objectives

- Establish a repeatable SaaS operating model that can onboard multiple independent customer organizations.
- Improve customer retention and servicing consistency through visible ownership, activity, and renewal obligations.
- Improve commission and financial traceability without becoming a full accounting platform.
- Reduce operational risk through documented responsibility, controlled visibility, retention policy, and auditability.
- Create a modular product that can enter additional markets and insurance lines through approved configuration and extensions rather than customer-specific forks.

## Target customers

### Primary market

- Small and mid-sized independent insurance brokerages.
- Insurance agencies representing one or more insurers, where local regulation permits.
- Multi-branch intermediary businesses requiring centralized governance and branch execution.
- Specialist intermediaries that need relationship, policy, renewal, activity, document, commission, and claims-coordination records.

### Secondary future market

- Larger intermediary networks requiring advanced integration, data residency, delegated administration, or dedicated service options.
- Managing general agents or similar intermediaries only after their distinct responsibilities are validated and approved.

### Excluded customer profile

Insurance carriers seeking a core underwriting, rating, policy administration, actuarial, reinsurance, or claims-payment platform are outside the product's intended role.

## Primary users

| User group | Business need |
|---|---|
| Tenant administrators | Govern tenant configuration, organizational setup, and business responsibility assignments |
| Branch managers | Supervise branch workload, service quality, renewals, and operational performance |
| Executives | Review tenant-wide performance, exposure, trends, and exceptions |
| Agents and service staff | Maintain approved relationship and servicing records and perform assigned operational work |
| Read-only stakeholders | Consult permitted business information without changing it |
| Nexovant platform operations | Operate the SaaS service and tenant lifecycle without routine access to tenant business content |

Role names and boundaries are defined in `03_RoleModel.md`; they do not specify authentication or authorization technology.

## Supported insurance business scenarios

The product scope supports the following business capabilities at an architectural level. Detailed rules require separately approved module specifications.

- Govern insurers, products, locations, classifications, and other shared reference data.
- Maintain tenant-owned party relationships and their approved contact and relationship context.
- Associate vehicles or other approved insured context with tenant relationships and policies.
- Record and service policy lifecycle information received from or issued through insurers, without performing carrier underwriting or rating.
- Track approved premium-related financial obligations, receipts, balances, and reconciliation references without acting as a general ledger or payment processor.
- Track commission expectations, statements, allocation, reconciliation, and exceptions according to approved rules.
- Identify renewal obligations, assign follow-up, and monitor outcomes.
- Plan and record business activities, reminders, communication outcomes, and responsibility.
- Classify, retain, and retrieve business documents according to tenant and regulatory policy.
- Coordinate and track claim-related service activity while the insurer remains responsible for adjudication, reserves, and settlement decisions.
- Produce governed operational reports and dashboards from authorized tenant data.
- Support head-office and branch operating views within a single tenant boundary.

## Product classification

| Classification | Decision | Rationale |
|---|---|---|
| Insurance Agency CRM | Supported operating profile | Agencies require relationship and policy-servicing coordination within the intended boundary |
| Insurance Broker CRM | Primary operating profile | Multi-insurer comparison, relationship breadth, renewals, commission, and servicing are central target needs |
| Multi-tenant SaaS | Required product model | Independent customer organizations require isolated ownership, configuration, and operations on a governed shared product |

The product should use the neutral term **insurance intermediary** in platform-level documentation. Tenant-facing terminology may reflect the tenant's approved agency or brokerage profile.

## Out of scope

- Carrier underwriting, risk acceptance, rating engines, actuarial models, and product pricing.
- Legal issuance or endorsement by the product where only an insurer may perform that act.
- Claims adjudication, reserve setting, settlement authority, and claims payment processing.
- Reinsurance, solvency, statutory insurer reporting, and carrier financial accounting.
- General ledger, payroll, tax filing, full accounts payable/receivable, or banking platform functions.
- Payment-card storage or payment processing until a separately approved regulated integration is designed.
- Consumer self-service portals, insurer portals, and marketplace/aggregator functions in the initial scope.
- Marketing automation, lead acquisition, and campaign management unless separately approved.
- Customer-specific source-code forks or tenant-specific business logic embedded in the shared product.
- Any claim that the product alone makes a tenant compliant with a law or regulator.

## Scope principles

- Local legal definitions and regulatory obligations override product terminology and must be assessed before market launch.
- Configuration may vary terminology, reference data, and approved rules; it must not bypass tenant isolation or create undocumented product variants.
- Integration with insurer or financial systems is a boundary capability, not permission to duplicate their source-of-truth responsibilities.
- A module name in the roadmap is not implementation approval.

## Future roadmap

| Horizon | Business outcome | Scope condition |
|---|---|---|
| Business architecture | Freeze tenancy, branches, roles, ownership, master data, and domain sequence | Approval of the Phase 3 architecture set |
| Core operations | Establish governed master data, party context, vehicle context, and policy servicing | Approved module specifications and jurisdiction review |
| Revenue and retention | Add financial traceability, commission, renewal, activity, and document capabilities | Core identifiers and ownership proven stable |
| Service breadth | Add claims coordination, operational reporting, and dashboards | Source modules and data quality controls operational |
| Ecosystem | Add approved insurer integrations, advanced analytics, mobile capabilities, and enterprise tenancy options | Separate security, compliance, integration, and commercial decisions |

No roadmap horizon commits dates, detailed features, or implementation. Each capability must pass the NDS feature gate.

## Approval criteria

This scope is ready for approval when Product Governance confirms the target intermediary market, the agency/broker dual-profile recommendation, the SaaS model, the stated exclusions, and the requirement for jurisdiction-specific review before launch.
