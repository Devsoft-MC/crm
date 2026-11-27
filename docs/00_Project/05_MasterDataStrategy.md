# Master Data Strategy

| Field | Value |
|---|---|
| Decision | Governed platform catalogs plus controlled tenant configuration |
| Status | Approved business architecture baseline |
| Owner | Nexovant Solutions Product Architecture |
| Effective date | 2026-11-23 |

## Objective

Provide consistent, reusable business vocabulary across tenants and modules without forcing every market, insurer, or tenant into one inflexible catalog. Master data describes reusable classifications and reference facts; it is not transactional business data.

This strategy defines ownership and usage only. It does not define database tables, APIs, screens, or synchronization implementation.

## Governance classes

| Class | Meaning | Change authority |
|---|---|---|
| Platform-fixed | Stable controlled code set whose meaning must be consistent across the product | Nexovant Product Governance through versioned change |
| Platform-curated | Shared canonical catalog maintained by Nexovant; tenants select, alias, or request additions but do not redefine canonical meaning | Nexovant Master Data Steward |
| Tenant-configurable | Values owned by one tenant within platform-defined semantic and validation boundaries | Tenant Admin or designated tenant data steward |
| Module-fixed | Workflow or semantic values controlled by an approved module specification, not general tenant lookup administration | Module owner through governed product change |

## Baseline master data catalog

### Geographic and localization reference

| Master data | Purpose | Owner | Configurable or fixed | Expected usage |
|---|---|---|---|---|
| Countries | Identify country and jurisdiction consistently | Platform | Platform-fixed using recognized codes | Addresses, insurer scope, policy jurisdiction, reporting, residency rules |
| States / Provinces / Regions | Identify first-level administrative areas | Platform | Platform-curated; tenant selects applicable values | Addresses, insurer and policy jurisdiction, regional reporting |
| Districts / Counties | Identify second-level administrative areas where used | Platform | Platform-curated with governed market additions | Addresses, branch coverage, geographic reporting |
| Cities / Localities | Normalize commonly used localities where reliable | Platform, with tenant stewardship for local additions | Platform-curated plus controlled tenant additions | Addresses and operational territory views |
| Currencies | Provide stable monetary currency semantics | Platform | Platform-fixed using recognized currency codes | Policy, financial, commission, reports |
| Languages | Identify supported communication and display languages | Platform | Platform-fixed supported set | Party preferences, documents, future localization |
| Time zones | Define operational and display time context | Platform | Platform-fixed recognized set | Tenant, branch, activity, reminder, reporting periods |

### Insurance market and product reference

| Master data | Purpose | Owner | Configurable or fixed | Expected usage |
|---|---|---|---|---|
| Insurance Companies | Canonically identify insurers/carriers and avoid duplicate naming | Platform Master Data Steward; tenant selects relationships | Platform-curated; tenant aliases and activation allowed | Policies, products, commission statements, claims coordination, reporting |
| Insurance Company Operating Units | Distinguish approved insurer branches, divisions, or servicing offices when operationally necessary | Tenant, based on insurer information | Tenant-configurable under a canonical insurer | Servicing contacts, policy source, commission and claim routing |
| Lines of Business | Classify broad insurance domains consistently | Platform Product Governance | Platform-fixed supported set | Product organization, policies, reports, roadmap control |
| Insurance Products | Represent insurer offerings used by a tenant | Tenant Product Steward | Tenant-configurable under insurer and line of business | Policy classification, commission rules, renewal and reports |
| Policy Types | Classify policy contracts at a reusable business level | Platform with tenant selection | Platform-curated; controlled tenant extensions | Products, policies, document requirements, reports |
| Coverage Types | Classify coverage concepts without storing policy terms | Platform/Module Steward | Platform-curated by supported line | Product and policy context, claims coordination, reporting |
| Premium Frequencies | Standardize payment/charging cadence descriptions | Platform | Platform-fixed | Policy and financial context |
| Policy Lifecycle Statuses | Give one governed meaning to product-supported lifecycle states | Policy module owner | Module-fixed | Policy processing, renewal eligibility, reports |
| Policy Cancellation Reasons | Classify approved cancellation outcomes | Tenant under platform categories | Tenant-configurable | Policy servicing, retention analysis, reporting |
| Renewal Outcomes | Classify completed renewal results | Renewal module owner | Module-fixed with tenant reason extensions | Renewal workflow, retention reporting |

### Vehicle reference

| Master data | Purpose | Owner | Configurable or fixed | Expected usage |
|---|---|---|---|---|
| Vehicle Manufacturers | Canonically identify manufacturers | Platform Master Data Steward | Platform-curated; tenant may request additions | Vehicle identification, policy context, reporting |
| Vehicle Models | Identify manufacturer-specific models | Platform Master Data Steward | Platform-curated; governed tenant additions where market data is incomplete | Vehicle identification and reporting |
| Vehicle Classes | Classify risk/operational class at a product-supported level | Platform Product Governance | Platform-curated | Vehicle and policy classification, reporting |
| Vehicle Body Types | Standardize physical body form | Platform | Platform-fixed supported set | Vehicle identification and reporting |
| Fuel Types | Standardize propulsion/fuel category | Platform | Platform-fixed supported set | Vehicle details, product eligibility context, reporting |
| Transmission Types | Standardize transmission category where relevant | Platform | Platform-fixed supported set | Vehicle details and reporting |
| Vehicle Usage Types | Describe approved business use classifications | Tenant under platform baseline | Tenant-configurable within supported categories | Policy context, service review, reporting |
| Registration Jurisdictions | Identify issuing jurisdiction | Platform | Derived from governed geography, not independently redefined | Vehicle registration context and validation |

### Party and relationship reference

| Master data | Purpose | Owner | Configurable or fixed | Expected usage |
|---|---|---|---|---|
| Party Types | Distinguish person and organization concepts supported by the product | Party module owner | Module-fixed | Party behavior, validation, relationships, reporting |
| Organization Types | Classify organization form for business context | Tenant under platform baseline | Tenant-configurable | Party segmentation and reporting |
| Contact Types | Classify phone, email, and other approved contact channels | Party module owner | Module-fixed supported channels | Contact validation, communication preference, activities |
| Address Types | Describe address purpose | Tenant under platform baseline | Tenant-configurable | Party, branch, insurer, and document correspondence context |
| Relationship Types | Define approved semantic links between parties | Tenant within platform constraints | Tenant-configurable | Party network context and authorized reporting |
| Identification Document Types | Classify identity/business documents without defining their values | Platform by jurisdiction | Platform-curated; market-specific | Party verification context and document classification |
| Communication Preferences | Standardize permitted/preferred communication channel intent | Party module owner | Module-fixed | Party servicing and activity planning |

### Operational and document reference

| Master data | Purpose | Owner | Configurable or fixed | Expected usage |
|---|---|---|---|---|
| Activity Types | Classify operational work and communication | Tenant under platform baseline | Tenant-configurable | Activities, workload, reporting |
| Activity Outcomes | Classify completed operational outcomes | Tenant within module-defined categories | Tenant-configurable | Activities, follow-up, reporting |
| Reminder Types | Classify reminder intent and behavior | Tenant | Tenant-configurable | Renewal and activity planning |
| Priority Levels | Provide consistent urgency semantics | Platform | Platform-fixed | Activities, renewals, claim coordination |
| Document Types | Classify business documents and drive governance policy | Tenant under platform baseline | Tenant-configurable | Document organization, requirements, retention, access |
| Document Confidentiality Classes | Express sensitivity and handling level | Platform Security/Data Governance | Platform-fixed | Document access, export, logging, retention |
| Document Source Types | Identify whether content came from tenant, customer, insurer, or another approved source | Document module owner | Module-fixed | Provenance, trust, audit, reporting |
| Relationship / Link Types for Documents | State the business context a document supports | Document module owner | Module-fixed | Document association without changing source-module ownership |

### Financial and commission reference

| Master data | Purpose | Owner | Configurable or fixed | Expected usage |
|---|---|---|---|---|
| Payment Methods | Classify how a payment is represented without storing payment credentials | Platform with tenant selection | Platform-curated | Financial records, reconciliation, reporting |
| Financial Transaction Types | Distinguish approved operational financial meanings | Financial module owner | Module-fixed | Premium-related financial context and reports |
| Tax and Fee Types | Classify approved taxes, levies, and fees by market | Tenant/Jurisdiction Steward | Tenant-configurable within jurisdiction rules | Financial context, policy totals, reporting |
| Reconciliation Statuses | Standardize reconciliation lifecycle | Financial module owner | Module-fixed | Financial exceptions and reporting |
| Commission Types | Classify commission arrangements | Tenant under module constraints | Tenant-configurable | Commission expectations, statements, reporting |
| Commission Basis Types | Identify the approved basis of calculation conceptually | Commission module owner | Module-fixed | Commission rule interpretation and audit |
| Commission Statement Statuses | Standardize statement/reconciliation lifecycle | Commission module owner | Module-fixed | Commission operations and reporting |
| Commission Exception Reasons | Classify discrepancies and resolution drivers | Tenant within module baseline | Tenant-configurable | Reconciliation, escalation, analysis |

### Claim coordination reference

| Master data | Purpose | Owner | Configurable or fixed | Expected usage |
|---|---|---|---|---|
| Claim Types | Classify claim coordination context by supported line | Claim module owner | Platform-curated by line | Claim coordination, reporting, document requirements |
| Loss / Incident Types | Classify reported event at a non-adjudicative level | Claim module owner | Platform-curated with tenant selection | Claim intake context, routing, reporting |
| Claim Coordination Statuses | Describe the tenant's service workflow, not insurer adjudication | Claim module owner | Module-fixed | Work tracking, follow-up, reporting |
| Claim Communication Types | Classify communications with customer, insurer, and other parties | Tenant under activity baseline | Tenant-configurable | Claim activities, audit, reporting |

## Exclusions from master data

The following are not lookup/master data:

- Individual parties, vehicles, policies, payments, commissions, activities, documents, claims, or reports.
- Free-text notes and user-entered business evidence.
- Credentials, permissions, or authentication factors.
- Values created only to control a single screen or technical implementation.
- Insurer decisions, policy terms, claim outcomes, or monetary transactions.

## Governance rules

- Each value has one owner, stable meaning, business definition, lifecycle state, and effective period where meaning changes over time.
- Values are retired/inactivated rather than deleted when referenced by historical records.
- Labels may be localized or tenant-aliased; stable meaning and identity do not change with display text.
- Tenant extensions cannot collide with or redefine platform-fixed values.
- Duplicate detection and merge decisions preserve references and audit history.
- Module-fixed values change through product/module governance, not tenant convenience.
- Importing external catalogs requires provenance, licensing, refresh ownership, correction, and failure policy.
- Master data changes are reviewed for historical reporting and cross-module consequences before activation.

## Selection precedence

```text
Platform-fixed semantics
        ↓
Platform-curated canonical catalog
        ↓
Tenant activation, alias, and permitted extension
        ↓
Module usage under approved business rules
```

Tenant flexibility is applied at selection and approved extension points; it does not override platform semantics or another tenant's choices.
