# Starter tokens and reference values

Use this file **only when the project has no existing design system**, or to fill a specific gap in one. If tokens already exist, extend them with the same naming convention instead of adding these.

## Spacing scale (4 px base)

| Token | Value | Typical use |
|---|---|---|
| `--space-1` | 4 px | icon-to-label gap |
| `--space-2` | 8 px | gap between related controls, min gap between touch targets |
| `--space-3` | 12 px | input padding, compact list items |
| `--space-4` | 16 px | card padding (mobile), form field gap |
| `--space-5` | 24 px | card padding (desktop), gap between groups |
| `--space-6` | 32 px | gap between sub-sections |
| `--space-7` | 48 px | gap between sections (mobile) |
| `--space-8` | 64 px | gap between sections (desktop) |
| `--space-9` | 96 px | hero / major page breaks |

## Type scale

Ratio ~1.25 (major third), with fluid sizes for large roles.

| Role | Size | Line-height | Weight |
|---|---|---|---|
| Display | `clamp(2.25rem, 1.6rem + 3vw, 3.5rem)` | 1.1 | 700 |
| Page heading (h1) | `clamp(1.75rem, 1.4rem + 1.6vw, 2.5rem)` | 1.2 | 700 |
| Section heading (h2) | `clamp(1.375rem, 1.2rem + 0.8vw, 1.75rem)` | 1.25 | 600 |
| Sub-heading (h3) | 1.125rem–1.25rem | 1.3 | 600 |
| Body | 1rem (16 px) | 1.5 | 400 |
| Small / supporting | 0.875rem (14 px) | 1.45 | 400 |
| Label / caption | 0.75rem–0.8125rem | 1.4 | 500 |

- Text measure: `max-width: 65ch` for running text (acceptable range 45–75ch).
- Use at most two font families; one is usually enough. Load only the weights you use.

## Color roles

Define roles, then map them per theme. Check every text/background pair.

| Role | Purpose | Minimum contrast |
|---|---|---|
| `--color-bg` | page background | — |
| `--color-surface` | cards, panels | — |
| `--color-surface-raised` | menus, dialogs | — |
| `--color-border` | dividers (decorative) | none required |
| `--color-border-strong` | input borders, component edges | 3:1 vs adjacent background |
| `--color-text` | body text | 4.5:1 |
| `--color-text-muted` | supporting text | 4.5:1 (still body text!) |
| `--color-accent` | primary actions, links | 4.5:1 as text; 3:1 as a button fill vs background |
| `--color-on-accent` | text on accent fill | 4.5:1 vs accent |
| `--color-focus` | focus ring | 3:1 vs adjacent colors |
| `--color-success / -warning / -danger / -info` | status | 4.5:1 when used as text; always paired with icon or text |

## Radii, borders, elevation

- Radii: pick 2–3 values (e.g. `4px` inputs/chips, `8px` cards/buttons, `16px` dialogs/sheets, `999px` pills) and keep them consistent.
- Borders: `1px` default; `2px` minimum for focus rings (with `outline-offset: 2px`).
- Elevation: 2–3 shadow levels max (resting card, raised menu, dialog). In dark themes, use lighter surfaces rather than stronger shadows.

## Motion tokens

| Token | Value | Use |
|---|---|---|
| `--duration-fast` | 120 ms | hover, press, toggle, small fades |
| `--duration-base` | 200 ms | dropdowns, tooltips, small panels |
| `--duration-slow` | 300 ms | modals, drawers, page-level transitions |
| `--ease-out` | `cubic-bezier(0.2, 0, 0, 1)` | elements entering |
| `--ease-in` | `cubic-bezier(0.4, 0, 1, 1)` | elements leaving |
| `--ease-in-out` | `cubic-bezier(0.4, 0, 0.2, 1)` | elements moving on screen |
| `--ease-spring` | `cubic-bezier(0.34, 1.56, 0.64, 1)` | small, deliberate overshoot (toggles, selection) |

## Breakpoints and test widths

- Design mobile-first; add breakpoints where the content breaks, not at device names. Common starting points: `40rem` (640 px), `48rem` (768 px), `64rem` (1024 px), `80rem` (1280 px).
- Always test at **320/360, 768, 1280** px; add **1440+** for wide layouts. Prefer container queries for components that live in different-width slots.

## Z-index layers

Use named layers instead of arbitrary numbers: `--z-base: 0`, `--z-sticky: 100`, `--z-dropdown: 200`, `--z-overlay: 300`, `--z-modal: 400`, `--z-toast: 500`.

## Starter CSS

```css
:root {
  /* spacing */
  --space-1: 0.25rem; --space-2: 0.5rem; --space-3: 0.75rem; --space-4: 1rem;
  --space-5: 1.5rem;  --space-6: 2rem;   --space-7: 3rem;    --space-8: 4rem;

  /* type */
  --font-sans: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
  --text-body: 1rem;
  --text-small: 0.875rem;
  --text-h1: clamp(1.75rem, 1.4rem + 1.6vw, 2.5rem);
  --text-h2: clamp(1.375rem, 1.2rem + 0.8vw, 1.75rem);

  /* color — light theme (verify contrast after changing any value) */
  --color-bg: #ffffff;
  --color-surface: #f7f7f8;
  --color-border: #e4e4e7;
  --color-border-strong: #8a8a93;
  --color-text: #18181b;
  --color-text-muted: #52525b;
  --color-accent: #2453d6;
  --color-on-accent: #ffffff;
  --color-danger: #b42318;
  --color-focus: #2453d6;

  /* shape & motion */
  --radius-sm: 4px; --radius-md: 8px; --radius-lg: 16px;
  --duration-fast: 120ms; --duration-base: 200ms; --duration-slow: 300ms;
  --ease-out: cubic-bezier(0.2, 0, 0, 1);
}

@media (prefers-color-scheme: dark) {
  :root {
    --color-bg: #111113;
    --color-surface: #1c1c1f;
    --color-border: #2e2e33;
    --color-border-strong: #71717a;
    --color-text: #f4f4f5;
    --color-text-muted: #a1a1aa;
    --color-accent: #7c9dff;
    --color-on-accent: #0b1020;
    --color-danger: #ff8a7a;
    --color-focus: #7c9dff;
  }
}

body {
  font-family: var(--font-sans);
  font-size: var(--text-body);
  line-height: 1.5;
  color: var(--color-text);
  background: var(--color-bg);
}

:focus-visible {
  outline: 2px solid var(--color-focus);
  outline-offset: 2px;
}
```

Only add the dark-theme block if the product supports dark mode (see `topics.md`).
