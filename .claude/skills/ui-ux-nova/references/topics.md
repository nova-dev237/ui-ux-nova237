# Additional topics

Open the section that matches the task.

## Dark mode and theming
- Build themes on semantic tokens (`--color-surface`, `--color-text`…), never by inverting colors or overriding components one by one.
- Dark surfaces: avoid pure black (`#000`) for large areas; use near-black (e.g. `#111113`) and express elevation with slightly lighter surfaces instead of heavier shadows.
- Desaturate and lighten accent colors for dark backgrounds; re-check every contrast pair — a valid light-mode pair says nothing about dark mode.
- Respect `prefers-color-scheme` by default; if the product offers a manual toggle, persist the choice and apply it before first paint to avoid a flash (inline script or server-rendered class).
- Set `color-scheme: light dark` so native controls and scrollbars match.
- Images and illustrations: provide dark-friendly variants or reduce brightness slightly; ensure transparent PNG logos remain visible.
- Support `forced-colors: active` (Windows High Contrast): don't rely on background images or box-shadows for meaning; use `outline` or borders that survive.

## UX writing and microcopy
- Labels describe the outcome: "Save changes", "Send invoice", "Delete project" — not "Submit", "OK", "Yes".
- Error messages: what happened + how to fix it, in plain language, without blame. "Card number is incomplete — it should have 16 digits", not "Invalid input".
- Confirmation dialogs for destructive actions name the object and the consequence: "Delete 'Q3 report'? This can't be undone." Buttons: "Delete report" / "Cancel".
- Use sentence case consistently; be concise; front-load the key word.
- Avoid filler and hype ("Unlock the power of…", "Seamless", "Revolutionary") unless it is the brand's established voice.
- Never invent product claims, numbers, testimonials, or customer logos.

## Loading states
| Expected wait | Pattern |
|---|---|
| < ~1 s | No indicator (avoid flashing a spinner); keep the previous content visible |
| ~1–10 s, content area | Skeleton matching the final layout (prevents layout shift) |
| ~1–10 s, action | Inline spinner in the button + disabled state + "Saving…" label |
| > ~10 s | Determinate progress bar with % or steps, cancel option, and allow leaving the page if possible |
| Background job | Non-blocking status (toast/notification) when it completes |

Delay spinners by ~300–500 ms so fast responses don't flash, and keep them visible for at least ~500 ms once shown to avoid flicker.

## Empty states
- First-use empty state: explain what will appear here and offer the primary action to create the first item (or import / sample data if the product supports it).
- No-results state: echo the query and filters, suggest how to broaden them, and offer a "Clear filters" action.
- Error-empty state: say it failed to load (not "nothing here"), and offer Retry.
- Keep illustrations optional and small; the message and action matter more.

## Performance as UX
- Core Web Vitals targets (good, 75th percentile): **LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1**.
- Images: correct dimensions (`width`/`height` or `aspect-ratio`), modern formats (AVIF/WebP), `loading="lazy"` below the fold, `fetchpriority="high"` on the LCP image, responsive `srcset`/`sizes`.
- Fonts: limit families and weights, `font-display: swap` (or `optional`), preload only the critical font, use a size-adjusted fallback to reduce layout shift.
- Reserve space for anything injected late (ads, embeds, banners, async content).
- Keep the main thread free during interaction: debounce expensive handlers, avoid giant re-renders on keystroke.

## Internationalization and RTL
- Expect translated text to be 30–40 % longer (up to 200 % for short labels); never size buttons or tabs to fit English text exactly.
- Use CSS logical properties (`margin-inline-start`, `padding-block`, `inset-inline-end`, `text-align: start`) so layouts mirror correctly with `dir="rtl"`.
- Mirror directional icons (arrows, back/forward, progress) in RTL; don't mirror logos, media controls, or checkmarks.
- Format dates, numbers, and currencies with `Intl` APIs; never concatenate translated sentence fragments.
- Set the `lang` attribute on `<html>` and on any inline foreign-language content.

## Navigation and information architecture
- Primary navigation: ideally 5–7 top-level items, labeled with the users' vocabulary, not internal team names.
- Show the current location (active nav item, breadcrumbs for deep hierarchies, page title that matches the link clicked).
- Mobile: a bottom tab bar suits 3–5 frequent destinations; a menu drawer suits larger, less frequent sets. Don't hide the single most important action in a hamburger menu.
- Search for content-heavy products: visible field on desktop, easy access on mobile, forgiving matching, and a useful no-results state.
- URLs reflect state (filters, tabs, pagination) so pages can be shared, bookmarked, and restored with the back button.

## From Figma (or other design files) to code
- Read the design's variables/styles first and map them to existing code tokens; flag mismatches instead of hard-coding new values.
- Treat the design as intent, not pixels: reproduce hierarchy, spacing rhythm, and states; adapt to real content and real breakpoints.
- Ask for (or define) missing states: hover, focus, error, empty, loading, long text, mobile layout — designs often show only the happy path.
- Reuse existing components; create a new one only when no existing component can be extended reasonably.
- Export assets at the right format (SVG for icons and logos, responsive raster for photos) and give them meaningful `alt` text or `alt=""` when decorative.

## UI code architecture and clean code
- **Follow existing conventions first.** In an existing codebase, match its folder layout, naming, state management, and styling system rather than introducing a second architecture.
- **Clean boundaries in new projects:** keep four distinct layers so UI changes don't break domain logic (and vice versa):
  1. `styles/` or `tokens/` — design tokens, base/reset styles, theme definitions.
  2. `components/ui/` — stateless or self-contained reusable primitives (Button, Input, Dialog, Badge) with no domain coupling.
  3. `features/` (or `pages/` / `routes/`) — screen composition and feature-specific components, colocated with their styles, hooks, and tests.
  4. `services/` or `domain/` — API clients, validation schemas, formatters, and business rules.
- **Presentational vs. container logic:** keep visual components easy to render and test in isolation (pass data and callbacks as props). Move fetching, caching, and side effects into dedicated hooks, stores, or controllers.
- **Single responsibility:** if a component mixes layout, data fetching, complex validation, and multiple modals in one large file, split it into cohesive sub-components and pure helper functions.
- **Styling hygiene:** consume semantic tokens instead of raw hex/pixel magic numbers; avoid `!important` overrides and scattered inline styles (reserve inline styles for genuinely dynamic runtime values such as coordinates or CSS custom properties).
- **Explicit states and types:** model async/UI states explicitly (e.g. discriminated union `idle | loading | success | error` instead of conflicting booleans) so impossible states cannot render.
- **Zero cruft:** delete unused components, dead CSS rules, debug logs, and commented-out code before finishing.

## Ethical design
- No dark patterns: confirmshaming, disguised ads, hidden costs added at checkout, forced continuity, pre-checked consent boxes, roach motels (easy signup, hard cancellation), fake urgency or scarcity.
- Consent and privacy choices are equally easy to accept or refuse.
- Cancellation and account deletion are as findable as signup.
- Don't personalize or target based on sensitive data (health, religion, sexuality, political views, financial hardship) without explicit consent.
