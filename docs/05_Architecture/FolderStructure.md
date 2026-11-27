# Folder Structure

## Repository layout

```text
/
├── docs/
│   ├── 00_Project/
│   ├── 01_Modules/
│   ├── 02_Database/
│   ├── 03_API/
│   ├── 04_UI/
│   ├── 05_Architecture/
│   ├── 06_Testing/
│   └── 07_Deployment/
├── src/
│   ├── Nexovant.InsuranceCRM.Api/
│   ├── Nexovant.InsuranceCRM.Application/
│   ├── Nexovant.InsuranceCRM.Domain/
│   ├── Nexovant.InsuranceCRM.Infrastructure/
│   ├── Nexovant.InsuranceCRM.Shared/
│   └── Nexovant.InsuranceCRM.Web/
├── .github/workflows/
├── Directory.Build.props
├── Directory.Packages.props
├── Dockerfile
├── docker-compose.yml
└── Nexovant.InsuranceCRM.sln
```

## Project folders

| Project | Existing top-level folders | Ownership |
|---|---|---|
| API | `Controllers`, `Extensions`, `Filters`, `Middleware` | HTTP host and composition |
| Application | `Common`, `DTOs`, `Features`, `Interfaces` | Use cases and ports |
| Domain | `Common`, `Entities`, `Enums`, `ValueObjects` | Business model and invariants |
| Infrastructure | `Configurations`, `Persistence`, `Repositories`, `Services` | Technical implementations |
| Shared | `Configuration`, `Constants`, `Responses`, `Utilities` | Approved cross-host contracts |
| Web | `Components`, `wwwroot` | Blazor presentation |

## Future feature layout

An approved module should use cohesive feature slices inside the established layer, for example:

```text
Application/Features/<Module>/<UseCase>/
Domain/<appropriate domain folder>/
Infrastructure/Persistence/Configurations/<Module>/
Api/Controllers/<Module>/
Web/Components/Pages/<Module>/
```

Create a folder only when it contains approved implementation. Avoid empty speculative trees. Names must match the module specification and `CodingStandards.md`.

## Documentation placement

- Product direction and governance live in `00_Project`.
- One authoritative specification per module lives in `01_Modules`.
- Cross-module technical standards live in their numbered area.
- Module-specific details remain in the module document and link to common standards instead of copying them.
- Diagrams and supporting assets, when needed, go in an `assets` folder beside the owning document and use relative links.

Project-structure changes require an approved reason and an update to this file and the root README in the same pull request.
