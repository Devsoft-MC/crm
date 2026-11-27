# Deployment Guide

## Status

The repository provides publishable API and Web hosts, a multi-stage Dockerfile, local Docker Compose orchestration, and a build workflow. A production hosting platform, registry, release workflow, secrets provider, database migration runner, and observability backend have not yet been selected. Selecting them requires an approved architecture decision.

`docker-compose.yml` is for local development and evaluation; it is not a production deployment manifest.

The reported PostgreSQL server layout and backup path are recorded in [Environment Configuration](EnvironmentConfiguration.md#documented-server-environment). Verify the server configuration and obtain the referenced schema backup before preparing a deployment that uses the existing database.

## Build artifacts

Create immutable Release artifacts from one reviewed commit:

```bash
dotnet restore Nexovant.InsuranceCRM.sln
dotnet build Nexovant.InsuranceCRM.sln --configuration Release --no-restore
dotnet test Nexovant.InsuranceCRM.sln --configuration Release --no-build
dotnet publish src/Nexovant.InsuranceCRM.Api/Nexovant.InsuranceCRM.Api.csproj --configuration Release --no-build --output artifacts/api
dotnet publish src/Nexovant.InsuranceCRM.Web/Nexovant.InsuranceCRM.Web.csproj --configuration Release --no-build --output artifacts/web
```

Record the commit, NDS/product version, dependency manifest, checksums, and CI run. Build once and promote the same immutable artifacts; do not rebuild per environment.

## Release process

1. Confirm the approved change set, release notes, test evidence, security review, and documentation.
2. Produce and scan immutable API and Web artifacts or container images.
3. Back up and verify recovery readiness before data-changing releases.
4. Apply approved migrations through a dedicated controlled deployment step, never application startup.
5. Deploy to a production-like environment and run smoke, integration, contract, and health checks.
6. Obtain required approval and promote the same artifacts to production.
7. Use a rolling, blue/green, or canary strategy selected for the hosting platform and compatibility needs.
8. Verify liveness, readiness, logs, error rate, latency, dependency health, and critical journeys.
9. Record the release result and monitor through the defined observation window.

## Health endpoints

- `/health/live` proves the API process can respond. Orchestrators use it only for restart decisions.
- `/health/ready` includes PostgreSQL connectivity and controls whether the instance receives traffic.

Health responses must not expose credentials, topology, or exception detail. The Web host requires a platform-appropriate probe before production deployment.

## Database deployment

- Review generated SQL and expected locks/data movement.
- Use expand-and-contract for incompatible changes.
- Keep deployed application versions compatible with the schema throughout rollout and rollback windows.
- Run migrations with a least-privileged deployment identity separate from the application runtime identity.
- Backfills are observable, resumable, throttled, and independently recoverable when risk warrants.
- Never modify or rerun an already applied migration as a new definition.

## Rollback and recovery

Every release defines rollback triggers, decision authority, compatible artifact version, database recovery approach, and maximum decision time. Prefer rolling back application artifacts when schema remains backward-compatible. If data transformation is irreversible, use a reviewed forward-fix or restore procedure rather than an unsafe down migration.

## Production readiness gate

- Hosting, network, TLS, DNS, scaling, availability, and capacity are approved.
- Managed secrets, key rotation, backup, restore, retention, and disaster recovery are tested.
- Logs, metrics, traces, dashboards, alerts, ownership, and on-call procedures are operational.
- Security headers, access controls, dependency/container scanning, and vulnerability response are verified.
- Deployment and rollback are rehearsed in a production-like environment.
- Data protection and regional/compliance requirements are approved.
