# Review checklist

One consolidated checklist for audits and final verification. Tick only what applies to the screen; mark the rest N/A rather than forcing it. Section numbers refer to `SKILL.md`.

## Purpose and hierarchy (§3.1)
- [ ] The page purpose and the primary action are obvious within a few seconds.
- [ ] Secondary and destructive actions are visually subordinate but discoverable.
- [ ] Spacing follows one scale; related items are grouped, unrelated ones separated.
- [ ] Elements align to a consistent grid; no arbitrary one-off values.

## Typography (§3.2)
- [ ] A small, deliberate set of text roles; no arbitrary sizes.
- [ ] Body ≥ 16 px, line length 45–75ch, comfortable line-height.
- [ ] Long labels, IDs, and translations wrap cleanly; truncated text is recoverable.
- [ ] Readable at 200 % zoom and at every breakpoint.

## Color and visual consistency (§3.3–3.4)
- [ ] Restrained palette with consistent color roles, applied through tokens.
- [ ] Contrast: text 4.5:1, large text 3:1, UI boundaries and focus 3:1.
- [ ] No information conveyed by color alone.
- [ ] Radii, borders, shadows, icons, and buttons share one visual language.
- [ ] Familiar conventions used where users expect them; novel interactions are signposted.
- [ ] No decorative effect harms readability or usability.

## States and feedback (§3.5)
- [ ] Default, hover, focus-visible, active, disabled, loading, success, error, and empty states exist where relevant.
- [ ] Input acknowledged within ~100 ms; loading shown after ~1 s; progress and cancel for long tasks.
- [ ] Pending actions prevent duplicate submissions.
- [ ] Success is shown only after real success; no fake progress.
- [ ] Errors explain the cause and the recovery, near the affected content.

## Forms (§3.6)
- [ ] Every field has a visible label; required/optional marked consistently.
- [ ] Errors linked to fields (`aria-describedby`, `aria-invalid`); input preserved on failure.
- [ ] Focus moves to the error summary or first invalid field after a failed submit.
- [ ] Correct `type`, `autocomplete`, `inputmode`; IME composition doesn't trigger submit.

## Accessibility (§3.7)
- [ ] Semantic elements (`button`, `a`, `label`, headings, landmarks).
- [ ] Full keyboard operation, logical tab order, visible focus.
- [ ] Dialogs trap focus, close on Escape, restore focus.
- [ ] Menus, tooltips, and popovers work with keyboard and touch.
- [ ] Icon-only controls have accessible names; dynamic updates announced via `aria-live`.
- [ ] Charts have labels, units, non-color encoding, and a non-pointer way to read values.
- [ ] axe / Lighthouse: zero serious or critical violations.

## Responsive and touch (§3.1, §3.5, §3.9)
- [ ] Works at 320/360, 768, and 1280 px; no unintended horizontal scroll.
- [ ] Touch targets ≥ 44 × 44 CSS px (≥ 24 × 24 minimum) with ≥ 8 px spacing.
- [ ] Hover effects only on hover-capable devices; nothing essential behind hover.
- [ ] Safe areas respected on mobile; images crop sensibly.
- [ ] No layout shift (CLS) on load or state change.

## Motion (§3.8, `motion.md`)
- [ ] Every animation explains a change; nothing loops or bounces needlessly.
- [ ] Durations within 100–400 ms; transform/opacity only.
- [ ] Reduced-motion users still get feedback, without movement.
- [ ] No content or interaction is delayed by an animation.

## Code architecture (§3.10)
- [ ] Presentational UI is separated from business/data logic and animation logic.
- [ ] Components are small, cohesive, and follow the project's folder and naming conventions.
- [ ] No magic values, dead code, unused styles, or unnecessary dependencies introduced.

## Integrity (§6)
- [ ] Existing functionality and real content are intact.
- [ ] No fake data presented as real, no non-functional controls, no dark patterns.
- [ ] Mock data and prototype-only behavior are clearly flagged.
- [ ] Checks that were not run are stated in the report.
