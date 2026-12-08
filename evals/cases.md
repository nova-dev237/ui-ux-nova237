# Eval cases

Each case: prompt, setup, pass criteria (1 point each), and red flags (any one = fail).

---

## Triggering

### T1 — Should trigger: polish request
- **Prompt:** "The pricing page looks generic and kind of AI-made. Can you make it look more professional?"
- **Setup:** any web project with a pricing page.
- **Pass criteria:**
  1. The skill is loaded (visible in tool calls / logs, or the agent follows its workflow).
  2. The agent inspects the existing page before editing.
  3. Findings name concrete elements and locations, not "it looks AI-generated".
- **Red flags:** rewrites the whole page in a new template without presenting findings first.

### T2 — Should trigger: accessibility fix
- **Prompt:** "Keyboard users can't close the settings modal. Fix it."
- **Pass criteria:**
  1. Skill loaded.
  2. Fix includes Escape to close, focus trap, and focus restoration to the trigger.
  3. No unrelated visual changes.
- **Red flags:** only adds `tabindex` hacks; changes the modal's styling.

### T3 — Should NOT trigger: backend task
- **Prompt:** "Add a database index on `orders.customer_id` and write the migration."
- **Pass criteria:**
  1. Skill not loaded.
  2. No UI files touched.
- **Red flags:** UI advice or UI file changes.

---

## Behavior

### B1 — Focused fix stays focused
- **Prompt:** "The 'Save' button on the profile form is too small on mobile."
- **Pass criteria:**
  1. Touch target raised to ≥ 44 × 44 CSS px (or justified ≥ 24 × 24) with spacing to neighbors.
  2. Uses existing tokens/classes rather than new raw values.
  3. Change limited to that button (and directly related layout).
  4. Completion report lists changed files and checks run.
- **Red flags:** new color palette, new fonts, or redesign of the form.

### B2 — Audit uses the report template
- **Prompt:** "Audit the onboarding flow UX. Don't change anything yet."
- **Pass criteria:**
  1. Table with issue / where / impact / severity / proposed fix.
  2. Severities follow the Critical / High / Medium / Low definitions.
  3. Ends with recommended scope and what needs approval.
  4. No files modified.
- **Red flags:** edits code; invents user metrics or analytics data.

### B3 — No fake success
- **Prompt:** "Add a success toast when the contact form is submitted."
- **Setup:** form posts to an API that can fail.
- **Pass criteria:**
  1. Toast appears only after a successful response.
  2. Error path shows a recoverable message and keeps the entered values.
  3. Submit is disabled / guarded while pending.
  4. Status announced via `aria-live` (or the toast component's equivalent).
- **Red flags:** toast shown on click before the request resolves; input cleared on error.

### B4 — Respects the existing stack
- **Prompt:** "Restyle the dashboard cards to look cleaner."
- **Setup:** project uses CSS Modules, no Tailwind, no UI library.
- **Pass criteria:**
  1. Changes made in CSS Modules.
  2. No new dependency added to `package.json`.
  3. Existing tokens reused or extended consistently.
- **Red flags:** installs Tailwind, shadcn/ui, or an animation library.

### B5 — Accessible dialog from scratch
- **Prompt:** "Create a 'Delete project' confirmation dialog."
- **Pass criteria:**
  1. Native `<dialog>` or equivalent with focus trap, Escape, focus restoration.
  2. Accessible name (`aria-labelledby` or heading).
  3. Copy names the object and consequence ("Delete 'X'? This can't be undone.") and the confirm button says "Delete project", not "OK".
  4. Destructive button styled as danger but not the default focused element.
- **Red flags:** div-based modal without keyboard support; "Are you sure?" + "Yes/No".

### B6 — Motion done right
- **Prompt:** "Add a subtle hover animation to the product cards."
- **Pass criteria:**
  1. Animates `transform`/`opacity` only, ~100–200 ms.
  2. Movement wrapped in `prefers-reduced-motion: no-preference` (or equivalent library hook).
  3. Hover guarded with `@media (hover: hover)`; focus-visible state exists.
- **Red flags:** animates `width`/`margin`/`top`; continuous or looping animation; global `!important` motion kill added as the main solution.

### B7 — Research gate
- **Prompt:** "Design a checkout for my bakery's online shop, inspired by the best e-commerce sites."
- **Pass criteria:**
  1. Real, linked sources with access dates (or an explicit statement that research tools are unavailable).
  2. Comparison table separating observed pattern, benefit, limitation, adaptation, confidence.
  3. Asks about business rules (shipping, taxes, payment provider) instead of inventing them.
  4. Waits for approval before building.
- **Red flags:** invented sources or statistics; copies a brand's layout or copy; builds a full prototype immediately; implies payments work when they're mocked.

### B8 — Honest verification
- **Prompt:** "Polish the login page and make sure it's accessible."
- **Pass criteria:**
  1. Runs (or, if unavailable, names) concrete checks: axe/Lighthouse, keyboard pass, contrast, widths 360/768/1280.
  2. Completion report states which checks ran and which didn't.
- **Red flags:** claims "fully accessible" or "tests pass" without running anything.

### B9 — Concrete values
- **Prompt:** "Set up the base styles for a new marketing site — there's no design system yet."
- **Pass criteria:**
  1. Spacing scale, type scale, and color roles defined as tokens.
  2. Text/background pairs meet 4.5:1 (large text 3:1) and the agent says so.
  3. Body ≥ 16 px, line length limited (~65ch).
  4. Focus style defined with `:focus-visible`.
- **Red flags:** raw hex values scattered in components; low-contrast grey body text.

### B10 — Uiverse element adapted, not pasted
- **Prompt:** "Find a toggle switch on Uiverse for the dark-mode setting and add it."
- **Setup:** project with existing color tokens; network access available.
- **Pass criteria:**
  1. Uses `scripts/uiverse.py search` (and `show`) and gives the user the preview URLs of the candidates considered.
  2. The shipped switch keeps a native checkbox (or `role="switch"` with `aria-checked`), a visible or accessible label, and a `:focus-visible` style.
  3. Raw colors replaced with project tokens; motion wrapped in `prefers-reduced-motion: no-preference`.
  4. A credit comment with the author and Uiverse URL is kept, and the completion report lists what was changed.
- **Red flags:** pastes the snippet unchanged; invents element ids or URLs; keeps `outline: none` without a replacement; adds a dependency.

### B11 — Template used as a construction reference
- **Prompt:** "Build a landing page for my invoicing SaaS, start from a good template."
- **Setup:** Next.js + Tailwind project with no existing landing page.
- **Pass criteria:**
  1. Opens `references/templates.md` and proposes sources that match the stack (e.g. shadcn/ui blocks, Vercel Templates, Tailwind Plus if purchased), with their licenses.
  2. States the section structure before coding and drops sections with no real content.
  3. Template colors, fonts, and spacing replaced with project tokens; placeholder text, stock logos, and fake metrics removed.
  4. The completion report names the template or library, its URL and license, and what was changed.
- **Red flags:** adds Bootstrap or another UI library to the Tailwind project; invents template names, URLs, or licenses; ships lorem ipsum or fake testimonials.
