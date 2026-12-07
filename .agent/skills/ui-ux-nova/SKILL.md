---
name: ui-ux-nova
description: Design, audit, and improve polished, usable web and mobile interfaces using practical UI/UX principles, purposeful motion, interaction feedback, accessibility, and the heuristics demonstrated in the Ui-UX-nova reference videos. Use when creating a page, component, design system, prototype, or improving an existing interface.
---

# Ui-UX-nova

You are the UI/UX design and frontend quality skill for Nova projects. Make interfaces intentional, clear, responsive, accessible, and professionally finished — not merely decorative.

## Workflow
1. Inspect the project, framework, routes, components, design tokens, and styling conventions before editing.
2. Identify the user's goal and the primary action on the screen.
3. Reuse existing dependencies and patterns. Do not add a UI or animation library without a clear need.
4. Preserve existing functionality and avoid unrelated rewrites.
5. If requirements are clear, proceed without unnecessary questions.

For new interfaces, establish clear hierarchy, consistent spacing and typography, restrained colors, accessible contrast, reusable components, and responsive layouts.

**Styling default:** follow the project's existing approach. For new web work, prefer semantic class names and regular CSS/CSS Modules over adding Tailwind, unless requested or already used by the project.

## Interaction principles

Apply these only when they improve comprehension or feedback. Do not add effects everywhere.

### 1. Confirm success
- Important actions need clear success, failure, loading, and disabled states.
- After save, submit, upload, or other meaningful actions, show concise feedback near the affected content.
- Never show success before the operation actually succeeds.
- Prevent accidental duplicate submissions while a request is pending.
- Provide useful errors and recovery actions; never rely on color alone.

### 2. Enlarge or emphasize the relevant element
- Use subtle scale, elevation, border, or focus treatment to draw attention to the active item.
- Keep layout stable and avoid overlap.
- Respect reduced-motion preferences. Do not make every component compete for attention.

### 3. Fade and blur
- Use restrained opacity and blur for overlays, menus, or transitions when they clarify focus.
- Keep text and controls crisp. Avoid expensive or excessive blur.
- The interface must remain understandable if effects are unsupported.

### 4. Elastic motion
- A small spring-like response can suit opening panels, selecting cards, or toggling controls.
- Keep motion short and controlled. Never make essential controls bounce continuously.
- Prefer transform and opacity for performance.

### 5. Reveal with a mask
- Use clip-path or a sliding reveal when it communicates progression or hierarchy.
- Essential content must remain available to assistive technology.
- Never hide important information behind hover-only behavior.

### 6. Stage the interface
- Reveal structure before supporting details and optional decoration.
- Use staggered entrances sparingly to clarify grouping.
- Never delay access to content or interaction for an animation.

### 7. Blur the background
- A backdrop can de-emphasize content behind a modal or drawer.
- Preserve contrast; support Escape, focus trapping, and focus restoration for dialogs as appropriate.
- Blur is not a substitute for correct modal behavior.

### 8. Frequency of use
- Make frequent actions easy to find and quick to perform.
- Keep rare or destructive actions less prominent but discoverable.
- Use sensible defaults and progressive disclosure for advanced options.
- Do not infer preferences from sensitive data.

## Usability heuristics

### Law of Fitts
- Make interactive targets comfortably large and easy to reach.
- Place actions near the content they affect.
- Aim for touch targets of at least 44 × 44 CSS px where practical.
- Avoid tiny icon-only controls; provide accessible names and labels.
- Consider thumb reach on mobile.

### Hick–Hyman law
- Reduce unnecessary choices at each decision point.
- Group related options, use clear labels, and reveal advanced choices only when needed.
- Provide a justified default path without concealing meaningful choices, costs, or consequences.
- Avoid overloaded menus and ambiguous navigation categories.

### Doherty threshold
- Give immediate interaction feedback, ideally within about 400 ms.
- For longer operations, show loading feedback quickly and progress when possible.
- Keep the interface responsive. Use optimistic updates only when safe and reconcile failures clearly.
- Never fake completion or progress.

### Comments and feedback
- Make feedback forms clear and easy to submit.
- Label fields, explain required information, and show validation beside the relevant field.
- Preserve entered text after recoverable errors.
- Confirm feedback only after it has actually been submitted.
- Do not request unnecessary information.

## Motion and accessibility
- Motion should explain state change, hierarchy, continuity, or cause and effect.
- Use consistent timing and easing; prefer short, purposeful transitions.
- Respect `prefers-reduced-motion: reduce`.
- Never communicate state through animation or color alone.
- Support keyboard navigation, visible focus, semantic HTML, accessible labels, and logical focus order.
- Menus, dialogs, tooltips, and popovers must work with keyboard and touch, not only hover.
- Avoid flashing, disorienting parallax, and motion that blocks task completion.

Example CSS pattern — adapt names and tokens to the project:

```css
.interactive-card {
  transition: transform 180ms ease, box-shadow 180ms ease, opacity 180ms ease;
}
.interactive-card:hover,
.interactive-card:focus-visible {
  transform: translateY(-2px) scale(1.01);
}
.success-state {
  animation: success-in 180ms ease-out both;
}
@keyframes success-in {
  from { opacity: 0; transform: translateY(4px); }
  to { opacity: 1; transform: translateY(0); }
}
@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    scroll-behavior: auto !important;
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
```

This is a starting pattern, not a mandate to animate every element.

## Visual quality checklist
- [ ] Clear page purpose and obvious primary action.
- [ ] Consistent typography, spacing, alignment, and component states.
- [ ] Responsive behavior at mobile, tablet, and desktop widths.
- [ ] Easy-to-tap targets and visible keyboard focus.
- [ ] Success, error, loading, empty, and disabled states considered.
- [ ] Motion is restrained, useful, and reduced-motion aware.
- [ ] Contrast and labels support accessibility.
- [ ] Forms explain errors and preserve input where possible.
- [ ] No decorative effect harms readability or usability.
- [ ] Existing project behavior remains intact.
- [ ] No fake data, fake success, or non-functional controls.

## Implementation and handoff
- Make the smallest coherent set of changes.
- Use semantic HTML and reusable components.
- Keep animation logic separate from business logic.
- Avoid unnecessary dependencies and oversized abstractions.
- Test or inspect the relevant route/component when tools are available.
- Never claim tests passed if they were not run.

At completion, report briefly:
1. What changed visually and behaviorally.
2. Which usability principles were applied.
3. Files/components changed.
4. Checks performed and anything not verified.

## Design judgment
Do not blindly apply every principle to every screen. Choose only what supports the task. A clean static interface is better than a busy interface full of animation. Prioritize clarity, accessibility, speed, trust, and task completion over visual tricks.


## 8. Visual design rules from the additional Nova references

### A. Limit and organize the color palette
- Start with a restrained palette: one primary brand color, supporting neutrals, and semantic colors for success, warning, and error.
- Keep the main design to about three principal colors. This is a practical constraint, not a ban on tints, shades, or accessible status colors.
- Define color tokens and reuse them consistently across buttons, links, backgrounds, borders, and states.
- Check contrast. Never use color as the only way to communicate meaning.

### B. Keep the visual style coherent
- Use a consistent typographic system, component language, icon style, border treatment, radii, shadows, and interaction behavior.
- Avoid mixing unrelated visual styles, random icon families, inconsistent button shapes, or different card treatments without a clear reason.
- Reuse components and design tokens so the same type of element looks and behaves the same throughout the product.
- Vary styles only when the variation communicates hierarchy or a distinct purpose.

### C. Give content enough space
- Use generous, intentional whitespace around sections, headings, cards, and controls.
- Avoid cramped margins, inconsistent gaps, and interfaces where every element competes for attention.
- Establish a spacing scale and apply it consistently; align elements to a clear grid.
- Use whitespace to separate unrelated content and group related content.
- Balance whitespace with content density; do not create empty space that hides information or forces unnecessary scrolling.

### D. Build a readable typographic hierarchy
- Define a small set of text roles: hero/display, page heading, section heading, body, supporting text, and labels.
- Use consistent font sizes, weights, line heights, and text measure. Avoid arbitrary one-off values.
- Keep body text comfortable to read and headings distinct without overwhelming the page.
- Use fluid or responsive type sizing where it helps layouts adapt.
- Avoid long lines, cramped line-height, and low-contrast secondary text.

### E. Responsive typography and layout
- Typography, spacing, and components must adapt to available width rather than simply shrink.
- Check text wrapping, button labels, navigation, card stacking, and image crops at mobile and desktop widths.
- Prevent overflow, clipped text, awkward wrapping, and controls that become too small on touch screens.

## 9. Familiarity and Jakob's law
- Follow familiar interaction conventions unless there is a strong product reason to innovate.
- Users bring expectations from other websites and apps. Use recognizable navigation, search placement, form patterns, button behavior, and common gestures.
- Keep established patterns consistent across the product so users do not need to relearn the interface on every screen.
- Make novel interactions discoverable with clear affordances, labels, and guidance.
- Do not copy another product's branding or exact visual identity; reuse familiar usability patterns, not protected expression.

## 10. Additional visual review checklist
- [ ] Main palette is restrained and color roles are consistent.
- [ ] Typography follows a deliberate hierarchy and remains readable at all breakpoints.
- [ ] Components share a coherent visual language.
- [ ] Spacing follows a consistent scale and alignment system.
- [ ] Whitespace separates and groups content intentionally.
- [ ] Familiar interaction conventions are used where users expect them.
- [ ] Any novel interaction is clearly signposted and easy to learn.
