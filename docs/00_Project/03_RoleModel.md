# Business Role Model

| Field | Value |
|---|---|
| Decision | Six baseline business roles with tenant and branch scope |
| Status | Approved business architecture baseline |
| Owner | Nexovant Solutions Product Architecture |
| Effective date | 2026-11-23 |

## Purpose

The role model describes business responsibility and visibility. It does not define identity providers, sign-in, credentials, tokens, permission storage, or authorization implementation.

Roles are assigned within an explicit scope:

- `Platform Super Admin` is a Nexovant platform-operations role.
- `Tenant Admin`, `Executive`, and optionally `Viewer` are tenant-wide roles.
- `Branch Manager`, `Agent`, and optionally `Viewer` are assigned to one or more branches.

A role never crosses the tenant boundary. Multiple-role assignment should be allowed only when responsibilities are compatible and the resulting access remains understandable and auditable.

## Responsibility hierarchy

```mermaid
flowchart TD
    PS[Platform Super Admin\nPlatform operations only]
    T[Tenant boundary]
    TA[Tenant Admin\nTenant governance]
    E[Executive\nTenant-wide oversight]
    BM[Branch Manager\nBranch accountability]
    A[Agent\nAssigned operations]
    V[Viewer\nScoped read-only access]

    PS -. operates SaaS lifecycle .-> T
    T --> TA
    T --> E
    T --> BM
    BM --> A
    T --> V
```

The diagram shows responsibility scope, not an inheritance or technical authorization hierarchy.

## Platform Super Admin

### Purpose

Operate the Nexovant SaaS platform and tenant lifecycle without participating in a tenant's insurance business.

### Responsibilities

- Govern platform reference data and supported product configuration.
- Provision, suspend, and offboard tenants through approved operational processes.
- Monitor service health, capacity, release state, and platform-level incidents.
- Coordinate auditable support and recovery procedures.

### Allowed operations

- Manage platform-governed reference definitions and tenant lifecycle status.
- Review platform operational metadata and de-identified service measures.
- Initiate an approved, time-bound support process when customer content access is legally and operationally justified.

### Restricted operations

- No routine visibility into tenant business content.
- No participation in tenant policy, financial, commission, renewal, claim, or customer decisions.
- No silent impersonation, unrecorded support access, or transfer of content between tenants.
- No override of tenant ownership, retention, or legal-hold obligations.

## Tenant Admin

### Purpose

Act as the tenant's accountable operational administrator for organization-wide configuration and responsibility assignments.

### Responsibilities

- Maintain tenant profile, branches, operating profile, and tenant-managed master data.
- Coordinate business-role and scope assignments through approved governance.
- Govern tenant-wide defaults, data quality, exports, and administrative audit review.
- Coordinate tenant onboarding, organizational changes, and offboarding obligations.

### Allowed operations

- Maintain tenant configuration and branch definitions.
- Govern tenant-managed reference values and business responsibility assignments.
- Review tenant-wide operational information required for administration.
- Request approved exports and retention actions within contractual and legal boundaries.

### Restricted operations

- No platform-wide configuration or access to another tenant.
- No bypass of approved business rules or audit history.
- No automatic authority to approve commercial, financial, commission, or claim outcomes merely because the user administers the tenant.
- No alteration of platform-governed reference definitions.

## Branch Manager

### Purpose

Own day-to-day operational performance and accountability for assigned branches.

### Responsibilities

- Allocate branch workload and monitor service completion.
- Oversee branch relationships, policy servicing, renewals, activities, documents, and approved claim coordination.
- Review branch data quality, exceptions, and operational reports.
- Escalate cross-branch and tenant-wide issues.

### Allowed operations

- Review and direct work within assigned branch scope.
- Reassign branch responsibility among eligible staff.
- Review branch operational, financial, commission, renewal, and claims-coordination information as permitted by tenant policy.
- Approve branch-level actions only where an approved module rule assigns that responsibility.

### Restricted operations

- No access to another tenant.
- No routine access to unassigned branches.
- No change to tenant-wide governance, platform reference data, or executive-only information.
- No authority to adjudicate claims or perform carrier-reserved decisions.

## Executive

### Purpose

Provide tenant-wide business oversight and decision support without routine operational record maintenance.

### Responsibilities

- Review tenant and branch performance, trends, exceptions, retention, and revenue indicators.
- Monitor governance, service quality, and concentration or operational risk.
- Sponsor approved business-policy and strategic changes.

### Allowed operations

- View authorized tenant-wide reports, dashboards, and supporting summaries.
- Compare branches and review escalated exceptions.
- Approve business decisions explicitly assigned to the executive role by an approved module specification.

### Restricted operations

- No platform administration or access to another tenant.
- No routine editing of operational records or tenant configuration.
- No unrestricted access to sensitive detail when aggregated or masked information satisfies the business need.
- No carrier-reserved underwriting or claim decisions.

## Agent

### Purpose

Perform assigned customer-facing and operational insurance-intermediary work.

### Responsibilities

- Maintain accurate approved relationship and servicing information.
- Carry out assigned policy, renewal, activity, document, financial-reference, commission-support, and claim-coordination work.
- Record outcomes, follow-up obligations, and exceptions promptly.
- Protect confidential information and escalate decisions outside assigned responsibility.

### Allowed operations

- Work with records assigned to the agent or within approved branch scope.
- Record and update business information required by approved workflows.
- View information necessary to complete assigned work.
- Produce permitted customer or operational outputs defined by an approved module.

### Restricted operations

- No access to another tenant or unassigned branch information.
- No tenant administration, platform reference governance, or broad executive reporting.
- No deletion, financial approval, commission override, or sensitive export unless an approved rule explicitly assigns it.
- No underwriting, claim adjudication, or insurer-only decision.

## Viewer

### Purpose

Provide controlled, read-only business visibility to audit, support, oversight, or specialist stakeholders.

### Responsibilities

- Consult authorized information for an approved business purpose.
- Report inaccuracies or concerns to the responsible operational owner.
- Respect data classification, export, and confidentiality constraints.

### Allowed operations

- View approved information within assigned tenant and branch scope.
- Run explicitly permitted read-only reports when included in the assignment.

### Restricted operations

- No creation, modification, deletion, assignment, approval, configuration, or workflow transition.
- No bulk export unless separately approved for the viewer's purpose.
- No access to hidden sensitive fields or another tenant.

## Role comparison

| Responsibility | Platform Super Admin | Tenant Admin | Branch Manager | Executive | Agent | Viewer |
|---|---:|---:|---:|---:|---:|---:|
| Operate SaaS tenant lifecycle | Yes | No | No | No | No | No |
| Govern tenant configuration | No | Yes | Limited branch input | No | No | No |
| Govern platform reference data | Yes | No | No | No | No | No |
| Tenant-wide business oversight | No | Administrative | No | Yes | No | If explicitly tenant-scoped |
| Branch work oversight | No | Administrative | Yes | Read oversight | No | Read only if scoped |
| Perform operational work | No | Not by default | By exception | No | Yes | No |
| Routine tenant-content access | No | Administrative need | Assigned branches | Governed tenant-wide view | Assigned scope | Assigned read-only scope |

## Governance rules

- Least responsibility is the default; roles reflect accountable work, not job titles alone.
- Sensitive approvals and segregation-of-duty combinations must be defined by each approved module.
- Tenant Admin is not an unrestricted business super-user.
- Platform Super Admin access to tenant content is exceptional and independently governed.
- Temporary coverage, delegation, and branch reassignment require an accountable owner, expiry, and audit trail.
- Detailed permissions will be defined during module design without changing these business-role boundaries.
