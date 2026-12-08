# Changelog

All notable changes to this skill. The format follows [Keep a Changelog](https://keepachangelog.com/) and the version is also stored in `metadata.version` inside `SKILL.md`.

## [2.1.0] — 2026-12-08

### Added
- **Uiverse.io support:** `references/uiverse.md` explains when to use the [Uiverse.io](https://uiverse.io/) community library, how to choose an element, and the required adaptation pass (semantics, tokens, states, contrast, motion, attribution).
- `scripts/uiverse.py` (Python 3, standard library only): `sync`, `categories`, `search` (by tags, category, stack), and `show` (code plus a ready-to-copy MIT attribution). It reads the official open-source archive [uiverse-io/galaxy](https://github.com/uiverse-io/galaxy) from a local cache, because uiverse.io blocks automated requests.
- Mode table and description now cover "find a ready-made component to adapt".
- Eval case B10 for adapting a Uiverse element.
- **Templates reference:** `references/templates.md` maps known website template and component sources (HTML5 UP, Start Bootstrap, Cruip, Vercel Templates, Astro Themes, Tailwind Plus, ThemeForest, shadcn/ui, Magic UI, HyperUI, Flowbite, Preline, DaisyUI…) to each stack with their licenses, gives section structures for common page types (SaaS landing, portfolio, e-commerce, local business, dashboard, docs/blog), and the adaptation pass required before shipping. Mode table updated; eval case B11.

### Changed
- Installers copy the skill's `scripts/` folder for Cursor too; `validate.sh` checks that mentioned scripts exist; CI smoke-tests the script.

## [2.0.0] — 2026-12-07

### Changed
- **Restructured `SKILL.md`** into one numbered flow: pick a mode → inspect → scope → apply rules → verify → report → hard rules. Removed the broken numbering and duplicated sections left by earlier additions.
- **Progressive disclosure:** `SKILL.md` is shorter; detailed material moved to `references/` (`tokens.md`, `motion.md`, `checklist.md`, `research-workflow.md`, `topics.md`), loaded only when needed.
- **Concrete values everywhere:** WCAG 2.2 contrast ratios, 4 px spacing scale, type scale and line length, motion durations and easing, breakpoints and test widths, touch-target sizes (44 px / 24 px minimum, 44 pt, 48 dp).
- Merged the three overlapping checklists into a single `references/checklist.md`.
- Merged "fade and blur" and "blur the background" into one motion pattern.
- Styling guidance no longer discourages Tailwind; the skill follows whatever the project already uses.
- Description rewritten with explicit trigger phrases so agents load the skill at the right time.
- The Antigravity copy now lives in `.agents/skills/` (shared with Codex) instead of the legacy `.agent/skills/`.

### Fixed
- **Doherty threshold:** direct feedback is now ~100 ms; ~400 ms is the target system response time; 1 s / 10 s thresholds added for loading and progress.
- **Reduced-motion example:** replaced the global `* { … !important }` override with an opt-in `prefers-reduced-motion: no-preference` pattern that keeps non-motion feedback; hover effects are now guarded with `@media (hover: hover)`.
- Moved the "sensitive data" rule out of "frequency of use" into the hard rules.
- README: removed references to a "conversation" and a non-existent ZIP; added sources and credits.

### Added
- Audit report template (issue / location / impact / severity / fix) with severity definitions, and a completion report template.
- Named verification tools: axe-core, Lighthouse, keyboard pass, contrast check, zoom and long-text stress tests.
- New topics: dark mode and theming, UX writing, loading and empty states, performance (Core Web Vitals), i18n/RTL, navigation and IA, Figma-to-code, UI code architecture / clean code, ethical design and dark patterns.
- `scripts/install.ps1` / `scripts/install.sh` to install into any project for Claude Code, Codex/Antigravity, Gemini CLI, GitHub Copilot, and Cursor.
- `scripts/sync.sh`, a `--check` / `-Check` drift mode for both sync scripts, and `scripts/validate.sh`.
- GitHub Actions workflow that validates metadata and copy sync.
- `evals/` with test cases for triggering and behavior.
- `CHANGELOG.md`, `.gitignore`, `.gitattributes`.

## [1.2] — earlier
- Added visual rules (restrained palette, coherent style, whitespace, typographic hierarchy, responsive layout) and Jakob's law.

## [1.1] — earlier
- Added design-review workflow, research-backed workflow, and context-specific checks.

## [1.0] — earlier
- Initial skill: interaction principles, usability heuristics, motion and accessibility guidance.
