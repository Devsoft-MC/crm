# Web Guidelines

These rules govern the Blazor Web App presentation host.

## Settings and Masters

Place initial setup and ongoing administration under **Settings → Masters**. Include tenants, branches, users, roles and permissions, and reference lists such as customer categories, insurers, insurance types, insurance products, and document types.

Show each settings page only to users with the relevant permission. Tenant administration follows the existing platform and tenant role boundaries. Keep day-to-day records and workflows, including customers, vehicles, policies, and renewals, in their own modules.

## Component boundaries

- Pages coordinate navigation and presentation; reusable components have one clear responsibility.
- UI components call application-facing API clients, never EF Core or infrastructure services.
- Do not place authoritative business rules in Razor markup or component event handlers.
- Prefer composition over inheritance and avoid general-purpose components before demonstrated reuse.

## Rendering and state

- Choose static, interactive server, or future WebAssembly rendering deliberately per use case.
- Keep server-side interactive state bounded, serializable where needed, and resilient to reconnects.
- Put shareable filter and navigation state in the URL.
- Do not store secrets or sensitive durable state in browser storage.
- Define behavior for prerendering, duplicate initialization, disconnect, reconnect, and expired state.

## Performance

- Minimize initial payload, unnecessary interactivity, repeated API calls, and large render trees.
- Virtualize or paginate large collections.
- Dispose subscriptions and cancellation resources.
- Measure representative production builds rather than relying on development performance.

## Security

- Treat all browser input and state as untrusted.
- Preserve antiforgery protections for browser-originated state changes where applicable.
- Encode output by default and prohibit unsafe raw HTML without reviewed sanitization.
- Use a reviewed Content Security Policy and security headers before production release.
- UI authorization cues never replace API enforcement.

## Accessibility and resilience

- Follow `UIStandards.md` and use semantic HTML before ARIA.
- Preserve meaningful URLs, browser navigation, focus, and page titles.
- Provide accessible loading and reconnect feedback.
- Test supported browsers, viewport sizes, keyboard-only use, zoom, and assistive technology.
