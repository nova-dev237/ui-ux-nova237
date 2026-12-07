# Motion patterns

Motion must explain something: a state change, hierarchy, continuity between two states, or cause and effect. If removing an animation loses no information, it is decoration — keep it subtle or drop it.

## Timing and easing

| What | Duration | Easing |
|---|---|---|
| Press, hover, toggle, color change | 100–150 ms | ease-out |
| Tooltip, dropdown, small popover | 150–200 ms | ease-out in, ease-in out |
| Modal, drawer, bottom sheet | 200–300 ms | ease-out in, ease-in out (exit ~20 % faster) |
| Large layout / page transition | 300–400 ms | ease-in-out |
| Stagger between list items | 20–40 ms each, cap total at ~300 ms | — |

Token values: see `tokens.md` → Motion tokens. Larger elements and longer distances may take slightly longer; nothing a user waits on should exceed ~400 ms.

## Patterns

Use a pattern only when it improves comprehension or feedback.

### 1. Confirm success
- Show concise feedback near the affected content (inline check, updated value, toast for off-screen effects) — only after the operation has actually succeeded.
- Pair any animation with text and an `aria-live="polite"` announcement.
- Errors use the same location, plus a recovery action.

### 2. Emphasize the relevant element
- Subtle scale (≤ 1.02), elevation, border, or background change on the active or hovered item.
- Keep layout stable: animate `transform`, not `width`/`height`/`margin`, so nothing around it shifts.
- Only one element should compete for attention at a time.

### 3. Fade, blur, and background de-emphasis
- Fade overlays, menus, and toasts in and out (opacity 0 → 1).
- A dimmed or blurred backdrop can de-emphasize content behind a modal or drawer; keep foreground text crisp and contrast intact.
- Blur is expensive: limit `backdrop-filter` to one layer, small blur radii (4–12 px), and provide a solid fallback (`@supports not (backdrop-filter: blur(1px))`).
- Blur is never a substitute for correct modal behavior (focus trap, Escape, focus restoration, `inert` background).

### 4. Spring / elastic response
- A small overshoot suits opening a panel, selecting a card, or toggling a switch. Use `--ease-spring` or a spring with high damping.
- Keep it short (≤ 300 ms) and single-shot. Essential controls never bounce continuously.

### 5. Mask reveal
- `clip-path` or a sliding reveal can communicate progression (steps, expanding sections).
- Hidden content must stay available to assistive technology when it's logically visible, and fully hidden (`hidden`, `inert`, or `display: none`) when it isn't.
- Never hide important information behind hover-only reveals.

### 6. Stage the interface
- Reveal structure first, then supporting details, then optional decoration.
- Stagger sparingly to clarify grouping; never delay access to content or interaction for an entrance animation.
- Avoid animating content on every scroll; one-time entrance is enough.

### 7. Shared-element and page transitions
- The View Transitions API (`document.startViewTransition`, or cross-document `@view-transition`) can preserve continuity between states. Feature-detect it and keep the instant fallback.

## Reduced motion

Prefer **opting in** to motion rather than globally killing it afterwards. Users with `prefers-reduced-motion: reduce` should still get feedback — just without movement (use opacity or color changes instead of travel, scale, or parallax).

```css
/* Base: no movement, instant or opacity-only feedback */
.interactive-card {
  transition: box-shadow var(--duration-fast) var(--ease-out),
              border-color var(--duration-fast) var(--ease-out);
}

/* Add movement only for users who haven't asked to reduce it */
@media (prefers-reduced-motion: no-preference) {
  .interactive-card {
    transition: transform var(--duration-fast) var(--ease-out),
                box-shadow var(--duration-fast) var(--ease-out);
  }

  @media (hover: hover) {
    .interactive-card:hover {
      transform: translateY(-2px);
    }
  }

  .success-state {
    animation: success-in var(--duration-base) var(--ease-out) both;
  }
}

/* Keyboard focus gets a visible ring regardless of motion preference */
.interactive-card:focus-visible {
  outline: 2px solid var(--color-focus);
  outline-offset: 2px;
}

@keyframes success-in {
  from { opacity: 0; transform: translateY(4px); }
  to   { opacity: 1; transform: translateY(0); }
}
```

In JavaScript (e.g. before running a JS-driven animation):

```js
const reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
```

If the project already uses an animation library (Framer Motion / Motion, GSAP, React Spring…), use its reduced-motion support (`useReducedMotion`, `gsap.matchMedia()`), don't add a second library.

A global `* { animation-duration: 0.01ms !important; }` override is a last-resort safety net for legacy codebases, not a default — it also removes useful non-motion feedback such as fades and spinners.

## Performance

- Animate `transform` and `opacity`; avoid animating `width`, `height`, `top`, `left`, `margin`, `box-shadow` on large areas, and `filter` on large elements.
- Use `will-change` only on elements about to animate, and remove it afterwards.
- No layout shift caused by animations (keep CLS at zero for interaction-driven changes).
- Test on a mid-range mobile device or with CPU throttling (4×) in DevTools.

## Avoid

- Flashing more than 3 times per second (WCAG 2.3.1), large parallax, auto-playing motion longer than 5 s without a pause control (WCAG 2.2.2).
- Animations that block input, delay content, or replay on every visit.
- Motion as the only signal of a state change.
