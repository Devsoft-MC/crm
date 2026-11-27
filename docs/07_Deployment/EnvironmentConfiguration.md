# Environment Configuration

## Principles

- Configuration varies by environment; compiled behavior does not.
- Secrets are supplied by an approved managed secret provider and never committed, logged, baked into images, or placed in client-delivered configuration.
- Strongly typed options validate required values at startup and fail fast with non-sensitive diagnostics.
- Environment variables use double underscores for nesting, for example `Database__ConnectionString`.
- Configuration changes follow review, audit, least privilege, and rollback controls.

## Supported environment names

| Environment | Purpose | Data rule |
|---|---|---|
| `Development` | Local engineering | Synthetic/local data only |
| `Test` | Automated integration and contract execution | Isolated, disposable synthetic data |
| `Staging` | Production-like release validation | Synthetic or approved anonymized data |
| `Production` | Customer-serving environment | Production controls and approved retention |

Do not create ad hoc environment names without documenting precedence, ownership, and operational behavior.

## Documented server environment

The *Nexovant Insurance CRM - Environment Details* document records the following PostgreSQL setup. The repository's local Compose file uses the same database, role, container, and network names. The server details are a documented reference pending live verification.

| Setting | Documented value |
|---|---|
| Server hostname | `nexovantserver` |
| Project root | `/opt/nexovant/insurance-crm` |
| PostgreSQL container | `nexovant-insurance-postgres` |
| Database | `nexovant_insurance` |
| Database user | `insurance_admin` |
| Docker network | `nexovant-insurance-network` |
| PostgreSQL data directory | `/opt/nexovant/insurance-crm/postgres-data` |
| SQL scripts directory | `/opt/nexovant/insurance-crm/sql` |
| Schema backup | `/opt/nexovant/insurance-crm/sql/InsuranceCRM_Schema_v1.sql` |

The [Table Registry](../02_Database/TableRegistry.md#documented-server-inventory) records the 21 reported tables and five customer categories. The backup is referenced by path and is absent from this workspace. The server's PostgreSQL image and runtime settings still need verification before using the host data directory in a deployment.

## Local PostgreSQL

Set `POSTGRES_PASSWORD` before using Compose. Use a local-only value without connection-string delimiters, such as an alphanumeric password. Compose initializes the documented database and role in the `insurance-postgres-data` named volume. The previous `postgres-data` volume, if present, remains available separately. PostgreSQL initialization settings apply when the data directory is empty. The local stack supports connectivity checks and does not apply the server schema.

## Current option sections

| Section | Purpose | Sensitive? | Notes |
|---|---|---:|---|
| `Application` | Product name, company, foundation version | No | Stable deployment metadata |
| `Database` | PostgreSQL connection and retry count | Connection string: Yes | Supply production credentials from managed secrets |
| `Cors` | Explicit allowed browser origins | No | Never use wildcard origins with credentials |
| `LoggingSettings` | Application and environment property names | No | Must remain consistent for log queries |
| `Serilog` | Levels, sinks, formatting, enrichment | Sink credentials: Yes | External sink credentials belong in secrets |

## Required production values

- `ASPNETCORE_ENVIRONMENT=Production`
- `ASPNETCORE_URLS` appropriate to the container/platform listener
- `Database__ConnectionString` from a managed secret
- `Database__MaxRetryCount` based on approved resilience behavior
- One indexed `Cors__AllowedOrigins__<n>` value per approved Web origin
- Any Serilog sink configuration and credentials required by the approved logging platform

The hosting platform supplies TLS termination and forwarded-header configuration according to an approved network design. Do not trust forwarded headers from arbitrary networks.

## Precedence and files

ASP.NET Core loads base settings, environment-specific settings, environment variables, and approved provider values. Higher-precedence sources override lower ones. Local defaults in `appsettings.json` and Docker Compose are not production secrets or production recommendations.

Do not add real credentials to:

- `appsettings*.json`
- Dockerfiles or Compose files
- source code, test data, logs, documentation, or CI workflow text
- browser or mobile configuration

## Change control

For every configuration key, document owner, environments, type, allowed range, default policy, sensitivity, restart/reload behavior, and rollback value. Validate changes in a lower environment, use staged rollout for high-risk values, and retain an audit trail.

## Logging configuration

- Production defaults to structured JSON and appropriate minimum levels.
- Debug or verbose logging in production is time-bounded, approved, and reviewed for sensitive content and cost.
- Enrich logs with application, environment, trace, and request context—not full request bodies or credentials.
- Retention, access, redaction, and deletion comply with the approved data classification policy.
