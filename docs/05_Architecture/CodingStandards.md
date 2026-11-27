# Coding Standards

The repository-level `.editorconfig`, `Directory.Build.props`, compiler, and analyzers are enforceable policy. Release builds must complete with zero warnings and errors.

## Namespace rules

- Use `Nexovant.InsuranceCRM.<Project>[.<Module>][.<Feature>]`.
- Namespaces follow project and meaningful folder ownership; do not mirror incidental folders mechanically.
- Use file-scoped namespaces and avoid reserved words or ambiguous abbreviations.
- A type belongs to the project that owns its responsibility, not the project where it is easiest to reference.

## Class naming

- Use PascalCase singular nouns that state responsibility.
- Prefer `sealed` when inheritance is not designed and tested.
- Avoid suffixes such as `Manager`, `Helper`, `Common`, or `Utility` when a precise capability name exists.
- One primary public type per file; keep types small and cohesive.

## Method naming

- Use PascalCase verb phrases that describe an observable action or result.
- Methods returning Boolean values use `Is`, `Has`, `Can`, or another clear predicate.
- Avoid `Process`, `Handle`, or `Do` without a specific domain or technical object.
- Keep parameter lists focused; introduce a named parameter object when inputs form a concept.

## Folder naming

- Use PascalCase nouns in source projects and the numbered documentation scheme defined by NDS.
- Use approved module names consistently across layers.
- Avoid catch-all folders and folders named after implementation phases.

## Async naming

- Asynchronous methods return `Task`, `Task<T>`, `ValueTask`, or `IAsyncEnumerable<T>` and end in `Async`.
- Pass `CancellationToken` through I/O and long-running boundaries; place it last and do not replace it with `CancellationToken.None` without reason.
- Do not block asynchronous work with `.Result`, `.Wait()`, or `.GetAwaiter().GetResult()`.
- Avoid `async void` except framework event handlers.

## DTO naming

- Name transport contracts by purpose: `<Action>Request`, `<Action>Response`, `<Resource>Summary`, or `<Resource>Details`.
- Do not use `Dto`, `Model`, or version numbers as a substitute for purpose unless a documented external convention requires it.
- DTOs contain no business behavior and do not double as EF Core entities or domain objects.
- Public DTO changes follow API versioning and contract review.

## Interface naming

- Prefix interfaces with `I` and name the capability or role, such as `IClock` or `IUnitOfWork`.
- Define interfaces at the boundary that consumes them, normally Application.
- Do not create one-member interfaces solely to mock concrete code or mirror every class automatically.

## Repository naming

- Introduce a repository only when an approved aggregate/use case needs a persistence abstraction.
- Application interfaces use `I<Aggregate>Repository`; Infrastructure implementations use `<Aggregate>Repository`.
- Avoid generic repositories and table-oriented methods that expose `IQueryable` across the boundary.
- Methods use domain/application language and protect aggregate and transaction boundaries.

## Service naming

- Name services after a narrow capability, such as `IDocumentStorage` or `SystemClock`, not `<Module>Service` by default.
- Domain services express business behavior that does not naturally belong to one entity or value object.
- Application services orchestrate use cases; infrastructure services implement technical ports.
- The suffix `Service` is allowed only when it adds clarity and the responsibility cannot be named more precisely.

## CQRS naming

- State-changing requests use an imperative name ending `Command`; handlers use `<CommandName>Handler`.
- Read requests use an intent name ending `Query`; handlers use `<QueryName>Handler`.
- Results use a purpose-specific name or the standard response contract.
- Commands and queries are immutable. A handler owns one use case and does not call another handler as a service locator.
- Validators use `<RequestName>Validator` and reference approved rule identifiers.

## Enum naming

- Enum type names and members use singular PascalCase names.
- Do not suffix the type with `Enum`.
- Define zero as `Unknown` or `None` when a default is meaningful; never rely on accidental numeric defaults.
- Persist stable explicit values only after compatibility review; do not expose numeric ordinals in public contracts unintentionally.
- Flags enums use plural names, powers-of-two values, and `[Flags]`.

## File naming

- The filename matches its primary type exactly, including casing.
- Razor components use PascalCase; configuration and documentation retain their established names.
- Partial type filenames use a stable qualifier only when framework generation or clear separation justifies it.
- Do not use numbered copies, personal suffixes, or vague names such as `Misc.cs`.

## Comments

- Prefer clear names and structure. Comments explain intent, constraints, tradeoffs, or externally imposed behavior—not syntax.
- Keep comments current in the same change as code.
- `TODO` and `FIXME` require an issue/reference, owner or resolution condition, and must not hide correctness or security work.
- Never leave secrets, personal data, disabled code, or speculative designs in comments.

## XML documentation

- Document public APIs and reusable abstractions where behavior is not self-evident.
- Include invariants, units, nullability, exceptions, cancellation, side effects, concurrency, and security expectations when relevant.
- Do not repeat the member name without adding meaning.
- Treat published XML documentation as part of the contract and keep examples compilable where practical.

## Formatting

- Use four spaces, UTF-8, LF endings, final newlines, file-scoped namespaces, nullable reference types, and implicit usings as configured.
- Prefer expression clarity over line-count reduction.
- Use braces consistently and keep one statement per line.
- Run `dotnet format` when applicable and never suppress an analyzer without a documented, narrowly scoped reason.
- Centralize dependency versions in `Directory.Packages.props` and build settings in `Directory.Build.props`.

## General quality rules

- Validate arguments and configuration at boundaries.
- Use structured, source-generated logging for hot paths and never log secrets or sensitive payloads.
- Inject time, randomness, file, network, and external dependencies when deterministic testing requires it.
- Make concurrency and transaction behavior explicit.
- Delete dead code; source control is the archive.
