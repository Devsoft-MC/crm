# Roadmap

This roadmap describes governance stages, not committed product features or delivery dates. Product scope requires separate approval through the module workflow.

| Stage | Objective | Exit criteria | Status |
|---|---|---|---|
| Foundation 1.0 | Establish buildable Clean Architecture hosts and platform concerns | Release build and deployment artifacts verified | Complete |
| NDS 1.0 | Establish documentation and development governance | Required standards published and linked from the root README | Complete |
| Business architecture 1.0 | Freeze product scope, tenancy, branches, roles, ownership, master data, and module sequence | Phase 3 architecture decisions approved and recorded | Complete |
| Quality baseline | Introduce automated test projects and architecture enforcement | CI executes unit, integration, contract, and architecture suites | Planned |
| Delivery baseline | Define managed secrets, deployment promotion, rollback, and observability | Approved deployment runbook validated in a non-production environment | Planned |
| Product increments | Deliver approved modules as small vertical slices | Each increment satisfies the NDS feature gate and acceptance criteria | Not scheduled |
| Mobile enablement | Add .NET MAUI clients against stable contracts | Separate mobile architecture and release approval | Not scheduled |

## Roadmap governance

- Dates, owners, and scope are added only after approval.
- A roadmap entry is not authorization to implement.
- Changes to architectural direction require a decision-log entry.
- Completed stages must reference objective evidence in the corresponding release or pull request.
