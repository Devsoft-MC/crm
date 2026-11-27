# UI Standards

## Core principles

- Design task-first, accessible, responsive experiences using approved product language.
- Keep business decisions in the application/domain boundary, not duplicated in UI components.
- Every asynchronous view defines loading, empty, success, validation, authorization, offline where applicable, and unexpected-error states.
- Preserve user input when recoverable errors occur.
- Do not expose stack traces, internal identifiers, or sensitive information.

## Page layout

- Use the shared application shell, content width, spacing scale, and responsive breakpoints.
- Give each page one visible `h1` and a meaningful document title.
- Place the primary task first, supporting information second, and destructive actions away from routine actions.
- Avoid dense dashboards or multi-column forms without validated user need.
- Maintain keyboard-visible focus order that follows the visual hierarchy.

## Navigation

- Navigation is consistent across pages and reflects approved information architecture, not backend structure.
- Clearly indicate the current location and preserve browser back/forward behavior on web.
- Deep links must restore the intended page state where safe.
- Hide or disable unavailable capabilities consistently according to the approved authorization UX; UI visibility is never a security control.
- Confirm navigation away from unsaved changes.

## Buttons

- Use one visually primary action per task region.
- Labels begin with a specific verb such as `Save`, `Submit`, or `Cancel`; avoid vague labels such as `OK`.
- Prevent accidental duplicate submissions while preserving progress and accessibility feedback.
- Destructive actions use distinct styling and confirmation proportional to reversibility.
- Icon-only buttons require an accessible name and tooltip where appropriate.

## Icons

- Use only the approved icon library and semantic mapping.
- Icons support text; they do not replace critical labels unless the meaning is universal and accessible.
- Decorative icons are hidden from assistive technology.
- Never use color or icon shape as the only carrier of status.

## Colors

The product palette is intentionally **not yet defined**. Future design tokens must be approved before implementation and documented here for:

- Brand, surface, text, border, focus, link, success, warning, error, and information roles.
- Light and dark theme behavior, if supported.
- WCAG contrast evidence for normal text, large text, controls, focus indicators, and graphical objects.

Do not introduce module-specific hard-coded colors. Use semantic tokens after the palette is approved.

## Forms

- Use visible persistent labels; placeholders are optional examples, not labels.
- Choose controls appropriate to the data type and provide format guidance before entry.
- Group related fields with headings or fieldsets and keep tab order logical.
- Clearly distinguish required and optional inputs.
- Disable submission only when the reason is apparent; otherwise allow submission and show actionable validation.
- Preserve entered values after server validation failures and protect against duplicate submission.
- Do not request data that is not required by an approved rule.

## Validation

- Apply fast client validation for usability and authoritative server validation for trust.
- Show a summary for page-level failures and inline messages adjacent to fields.
- Move focus to the summary or first invalid field after failed submission.
- Messages state what is wrong and how to correct it without blaming the user.
- Use the same approved limits and vocabulary as the API/module contract.
- Never reveal sensitive existence or authorization information through validation.

## Tables

- Use tables only for genuinely tabular comparisons; provide semantic headers and captions where needed.
- Define responsive behavior instead of relying on uncontrolled horizontal overflow.
- Keep sorting state visible and keyboard accessible.
- Use server-side pagination/filtering for large datasets and retain query state in navigable URLs on web.
- Provide loading, empty, no-results, error, and stale-data states.
- Bulk selection and actions require explicit scope and confirmation.

## Dialogs

- Use dialogs for short, interruptive decisions—not general page content or complex workflows.
- Provide a descriptive title, initial focus, focus trap, keyboard dismissal where safe, and focus restoration.
- Clearly distinguish confirm and cancel actions.
- Destructive confirmations name the consequence and recovery behavior.
- Never stack dialogs.

## Notifications

- Use inline feedback for errors the user must resolve.
- Use transient notifications for non-critical confirmations; do not make them the only record of important outcomes.
- Announce dynamic notifications to assistive technology with appropriate live-region priority.
- Avoid exposing sensitive data and avoid notification floods.
- Long-running work must provide durable status rather than an indefinite spinner or transient toast.

## Accessibility baseline

Target WCAG 2.2 AA. New screens require keyboard, focus, zoom/reflow, contrast, semantic structure, screen-reader labeling, reduced-motion, error identification, and touch-target review before approval.
