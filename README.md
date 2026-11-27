# Nexovant Insurance CRM

Nexovant Insurance CRM is a long-term commercial SaaS product by Nexovant Solutions. The repository contains Foundation Version 1.0 and the **Nexovant Development Standard (NDS) Version 1.0**. The server environment document lists 21 PostgreSQL tables. Business entities, EF mappings, migrations, authentication, and business APIs are still pending in the application.

NDS is the engineering governance baseline for developers and AI agents. Standards in [`docs`](docs/00_Project/Vision.md) are mandatory unless an approved architecture decision explicitly defines an exception.

## Project overview

The solution provides a buildable technical foundation for a versioned .NET API, a Blazor Web App, PostgreSQL persistence infrastructure, and future .NET MAUI clients. The approved business architecture positions the product as a multi-tenant SaaS CRM for insurance agencies and brokerages, with tenant-owned data and branch-scoped operations. Product capabilities will be introduced only as approved, documented, tested vertical slices.

See [Product Scope](docs/00_Project/01_ProductScope.md), [Tenant Model](docs/00_Project/02_TenantModel.md), and the [Business Architecture Decision Record](docs/00_Project/07_ArchitectureDecisionRecord.md).

The named files in `docs/01_Modules` are planning placeholders. Their presence does not approve or define those modules.

## Architecture

The solution follows Clean Architecture with dependencies directed toward stable policy:

```text
Web ───────────────────────────────> Shared
API ─────────> Application ────────> Domain
 │                  │
 └────────> Infrastructure ────────> Domain
                    │
                    └──────────────> Shared
```

- **Domain** is the independent business core and remains empty until requirements are approved.
- **Application** owns future use cases and ports, depending only on Domain and narrowly approved Shared contracts.
- **Infrastructure** owns EF Core, PostgreSQL, and external technical implementations.
- **API** is the versioned HTTP host and composition root.
- **Web** is the independent Blazor presentation host so the API remains reusable by future mobile clients.
- **Shared** contains deliberately shared, transport-neutral contracts and configuration.

See [Clean Architecture](docs/05_Architecture/CleanArchitecture.md) and [Dependency Rules](docs/05_Architecture/DependencyRules.md).

## Folder structure

```text
Nexovant.InsuranceCRM.sln
├── docs
│   ├── 00_Project
│   ├── 01_Modules
│   ├── 02_Database
│   ├── 03_API
│   ├── 04_UI
│   ├── 05_Architecture
│   ├── 06_Testing
│   └── 07_Deployment
├── src
│   ├── Nexovant.InsuranceCRM.Api
│   ├── Nexovant.InsuranceCRM.Application
│   ├── Nexovant.InsuranceCRM.Domain
│   ├── Nexovant.InsuranceCRM.Infrastructure
│   ├── Nexovant.InsuranceCRM.Shared
│   └── Nexovant.InsuranceCRM.Web
├── .github/workflows/build.yml
├── Dockerfile
└── docker-compose.yml
```

The detailed ownership and future feature layout are defined in [Folder Structure](docs/05_Architecture/FolderStructure.md).

## Documentation structure

| Area | Purpose | Entry point |
|---|---|---|
| `00_Project` | Product scope, SaaS operating model, roles, ownership, master data, roadmap, decisions, and documentation history | [Product Scope](docs/00_Project/01_ProductScope.md) |
| `01_Modules` | Authoritative module specifications and required template | [Module Template](docs/01_Modules/ModuleTemplate.md) |
| `02_Database` | Data ownership, registry, naming, and candidate governance | [Database Overview](docs/02_Database/DatabaseOverview.md) |
| `03_API` | REST, versioning, response, pagination, filter, sort, and search contracts | [API Standards](docs/03_API/ApiStandards.md) |
| `04_UI` | Cross-client UI, future mobile, and Blazor Web guidance | [UI Standards](docs/04_UI/UIStandards.md) |
| `05_Architecture` | Clean Architecture, layout, code, and dependency standards | [Coding Standards](docs/05_Architecture/CodingStandards.md) |
| `06_Testing` | Test levels, quality gates, and delivery checklist | [Testing Strategy](docs/06_Testing/TestingStrategy.md) |
| `07_Deployment` | Artifact promotion, environment configuration, release, and recovery | [Deployment Guide](docs/07_Deployment/DeploymentGuide.md) |

## V1 design principles

Follow these rules when specifying, implementing, and reviewing V1 modules. They come from the *Nexovant Insurance CRM V1 - Design Principles* document and apply alongside the module approval process below.

1. **Minimize data entry.** Ask only for information most customers need to provide.
2. **Derive values where possible.** Use defaults and automation for information the system can determine.
3. **Require explicit selection of special categories.** Users must deliberately choose Corporate, Fleet Owner, Dealer, or Referral Partner.
4. **Require customer name and mobile number.** Both fields are mandatory for a customer.
5. **Support multiple contacts.** Use `PartyContact` for alternate customer contacts.
6. **Link contacts to the customer.** `Party` is the parent of `PartyContact`, including when the customer has multiple vehicles.
7. **Use registration number as the primary vehicle lookup.** Users must be able to find a vehicle by its registration number.
8. **Focus V1 on Indian motor insurance.** Start with workflows for this market and insurance line.
9. **Enter premiums manually in V1.** Premium entry works independently of a premium calculator.
10. **Make policy renewal the core workflow.** Design related modules around the data and actions needed for policy renewals.
11. **Support multiple vehicles per customer.** Adding vehicles leaves the customer category unchanged.
12. **Treat Fleet Owner as a business classification.** Determine it through an explicit category choice independent of vehicle count.
13. **Keep the V1 schema frozen at 21 tables.** This baseline includes `PartyContact`, recorded as `partycontact` in PostgreSQL. See the [Table Registry](docs/02_Database/TableRegistry.md#documented-server-inventory).
14. **Define business workflows first.** Document and approve the workflow before designing APIs or screens.
15. **Make lookup fast.** Support search by mobile number, vehicle registration number, policy number, and customer name.

Use **Settings → Masters** for tenants, branches, users, roles, permissions, and other setup lists. Keep day-to-day CRM work in its own modules. See [Web Guidelines](docs/04_UI/WebGuidelines.md#settings-and-masters).

## Module development workflow

Every product increment follows this gated sequence:

```text
Business Discussion
        ↓
Module Specification
        ↓
Approval
        ↓
Domain Model
        ↓
Database Design
        ↓
Application Layer
        ↓
API
        ↓
UI
        ↓
Testing
        ↓
Documentation Update
        ↓
Merge
```

Each stage produces reviewable evidence. A later stage cannot silently redefine an approved earlier artifact; proposed changes return to the appropriate review gate.

### Mandatory feature gate

No feature may be implemented unless:

- Module documentation exists.
- Business rules are approved.
- The [Table Registry](docs/02_Database/TableRegistry.md) is updated, including `Not applicable` when no table is required.
- The [Decision Log](docs/00_Project/DecisionLog.md) is updated if architecture changes.
- This README is updated if project structure changes.

Reviewers must reject implementation that lacks this evidence.

## Coding standards

The source uses nullable reference types, centralized package versions, repository-wide build properties, `.editorconfig`, strict analyzers, and warnings as errors. Names identify purpose and ownership; asynchronous APIs carry cancellation; DTOs are separate from domain and persistence models; generic speculative abstractions are prohibited.

The complete rules are in [Coding Standards](docs/05_Architecture/CodingStandards.md). A Release build must finish with zero warnings and errors.

## Database standards

PostgreSQL is the system of record and EF Core is the ORM/migrations mechanism. The foundation has a connectivity-only `DbContext`. See the [Table Registry](docs/02_Database/TableRegistry.md) for the documented server inventory and [Environment Configuration](docs/07_Deployment/EnvironmentConfiguration.md) for the server layout and schema backup location.

Future schema work requires approved ownership, registry entry, naming/constraint review, data classification, migration and compatibility plans, PostgreSQL integration tests, and a recovery strategy. See [Database Naming Standards](docs/02_Database/NamingStandards.md).

## API standards

Future APIs use HTTPS, JSON, URL-segment major versioning beneath `/api/v1`, explicit transport contracts, standard success/paged responses, and RFC 7807 Problem Details. Pagination, filtering, sorting, searching, status codes, idempotency, concurrency, and compatibility must be specified per endpoint.

See [API Standards](docs/03_API/ApiStandards.md), [API Versioning](docs/03_API/ApiVersioning.md), and [Response Standards](docs/03_API/ResponseStandards.md).

## Technology stack

- .NET 9 and ASP.NET Core Web API
- Blazor Web App with server interactivity
- Entity Framework Core 9 and PostgreSQL through Npgsql
- API versioning, Swagger/OpenAPI, Serilog, CORS, health checks, and Problem Details
- Docker Compose and GitHub Actions
- Future .NET MAUI clients; no mobile project exists yet

## Build and run locally

Install a .NET 9-compatible SDK and PostgreSQL, then run:

```bash
dotnet restore Nexovant.InsuranceCRM.sln
dotnet build Nexovant.InsuranceCRM.sln --configuration Release --no-restore
dotnet test Nexovant.InsuranceCRM.sln --configuration Release --no-build
Database__ConnectionString='Host=localhost;Port=5432;Database=nexovant_insurance;Username=insurance_admin;Password=replace-me' dotnet run --project src/Nexovant.InsuranceCRM.Api
dotnet run --project src/Nexovant.InsuranceCRM.Web
```

In Development, Swagger UI is available at `https://localhost:7100/swagger`. Operational probes are available at `/health/live` and `/health/ready`; readiness verifies database connectivity.

For the local container stack:

```bash
POSTGRES_PASSWORD='replace-me' docker compose up --build
```

Compose initializes a local PostgreSQL database for connectivity checks. The server table definitions and category rows require the separately referenced schema and seed sources. Use a local-only password without connection-string delimiters for the example above. See [Environment Configuration](docs/07_Deployment/EnvironmentConfiguration.md).

## VPS access during development

Use the Contabo VPS database on `nexovantserver` to verify the existing schema. Build and test application changes against a separate local or test database. Follow the database design and migration review process above before applying changes to the VPS.

The project directory on the VPS is `/opt/nexovant/insurance-crm`. PostgreSQL runs in the `nexovant-insurance-postgres` container on the `nexovant-insurance-network` Docker network. The host data directory is `/opt/nexovant/insurance-crm/postgres-data`, and the SQL scripts are in `/opt/nexovant/insurance-crm/sql`.

1. Use the gitignored `.env` for `SSH_HOST`, `SSH_USER`, `SSH_PORT` (default `22`), and `SSH_PROJECT_ROOT`. Set `SSH_PRIVATE_KEY_PATH` to the absolute path of your private key if you use a specific key. Otherwise, use the identity supplied by your SSH configuration or agent. Verify the VPS host-key fingerprint before trusting it on a new machine.
2. Load the SSH and PostgreSQL connection variables from your local `.env` into your shell. Connect using the command below. Add `-i "$SSH_PRIVATE_KEY_PATH"` before the destination if you configured an explicit key path.

   ```bash
   ssh -p "$SSH_PORT" "$SSH_USER@$SSH_HOST"
   ```

3. For PostgreSQL access from your workstation, keep this SSH forward open in a separate terminal. The tunnel listens on workstation loopback and forwards to port `15433` on VPS loopback. Add the same `-i` option if needed.

   ```bash
   ssh -N -o ExitOnForwardFailure=yes -p "$SSH_PORT" \
     -L "127.0.0.1:${POSTGRES_PORT}:127.0.0.1:${POSTGRES_PORT}" \
     "$SSH_USER@$SSH_HOST"
   ```

4. Connect through the tunnel to `nexovant_insurance` as `insurance_admin`. The attachment specifies `POSTGRES_HOST=localhost` and `POSTGRES_PORT=15433`. Use `VPS_POSTGRES_PASSWORD` from `.env` when prompted. `POSTGRES_PASSWORD` is reserved for the local Docker Compose database.

   ```bash
   psql -h "$POSTGRES_HOST" -p "$POSTGRES_PORT" -U "$POSTGRES_USER" -d "$POSTGRES_DB" -W
   ```

Keep passwords and private keys out of project documentation, command arguments, and Git. Verify the live schema against the SQL scripts before using a dated backup as the basis for application mappings or migrations. See [Environment Configuration](docs/07_Deployment/EnvironmentConfiguration.md#documented-server-environment) for the inventory and backup path.

## Future development process

1. Start with business discussion; do not begin with code or schema.
2. Copy `ModuleTemplate.md`, assign accountable owners, and complete all 18 sections.
3. Resolve unknown rules and dependencies and record architecture decisions before approval.
4. Approve explicit scope, rules, contracts, data ownership, acceptance criteria, security, and operational expectations.
5. Implement the smallest end-to-end slice while preserving dependency rules.
6. Add automated evidence at the appropriate test levels and complete the test checklist.
7. Update module history, registries, standards, release/deployment material, and this README where applicable.
8. Merge only after automated gates and accountable human review pass.

Unscheduled ideas remain documentation placeholders. They must not produce speculative entities, tables, repositories, services, endpoints, screens, or infrastructure.
