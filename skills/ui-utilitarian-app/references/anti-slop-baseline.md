# Utilitarian App — Anti-Slop Baseline

Universal hygiene checklist for every `ui-utilitarian-app` project regardless of chosen flavor (includes distilled craft checks from `jakubkrehel/skills`, `emilkowalski/skills`, and `tastemaker`).

## 1. Typography & Hierarchy Checks
- [ ] **Font discipline:** Maximum 2 font families (1 UI sans + 1 monospace for IDs/code/numbers). Weight `>= 400` below `18px`.
- [ ] **Readable floor & mobile inputs:** Body/table text `>= 13px` (`14px` default); micro-labels `>= 11px`; inputs `>= 16px` on mobile to prevent iOS Safari auto-zoom.
- [ ] **Unitless line-height & wrapping:** `1.2–1.3` headings, `1.5–1.6` body (`1.4+` on 3+ line cells); `text-wrap: balance` on short titles, `text-wrap: pretty` on descriptions, `overflow-wrap: break-word` on IDs/URLs.
- [ ] **Tabular numbers:** Every metric, timestamp, ID, counter, percentage, and price uses `font-variant-numeric: tabular-nums`.

## 2. Spacing, Geometry & Overflow Checks
- [ ] **Consistent 4px/8px rhythm & concentric radii:** Uniform gaps; nested surfaces (`<= 24px` padding) follow `outerRadius = innerRadius + padding + borderWidth`.
- [ ] **Baseline & optical alignment:** Toolbar inputs, selects, and buttons share the same height (`32px`/`36px`) and baseline; nudge icon-side padding `-2px` where optically tight; match icon stroke weight to adjacent text (`1.5px` @ 400 -> `2.5px` @ 700).
- [ ] **Flex/Grid overflow & sticky scroll safety:** `min-width: 0` on text flex children, `minmax(0, 1fr)` on grid tracks, `flex-shrink: 0` on icons/avatars, `scroll-padding-block-start` on sticky-header containers, `overscroll-behavior: contain` on scrollable dialogs/menus.
- [ ] **No orphan headers & zero interaction CLS:** Section titles sit closer to their content (`8–12px`) than the prior section (`24–32px`); dynamic labels (`Save` -> `Saving…`) and validation errors never shift adjacent buttons.

## 3. Pairwise Contrast, Color & Accessibility Checks
- [ ] **Pairwise WCAG AA contrast:** Verify *every rendered pairing* (badges, hover states, input borders, table stripes)—`>= 4.5:1` text, `>= 3:1` large text and UI component boundaries/focus rings. Fix failing pairs by adjusting OKLCH lightness `L` or falling back to neutral.
- [ ] **Semantic restraint & non-color cues:** Neutral chrome carries 90% of UI; fill at most **one** primary action per view; pair status colors (`>= 15°` from accent hue) with an icon or text label.
- [ ] **Hit areas & keyboard/focus:** Visible `:focus-visible` ring on every control; native `<button>`/`<a href>` over clickable `<div>`; `>= 24x24px` hit target (`40–44px` via pseudo-element where feasible); `@media (hover: hover)` for hover-only styles; `100dvh` instead of `100vh` for full-height panes.

## 4. Banned AI-Slop Tropes (Must Be Zero)
- [ ] Zero gratuitous purple-to-cyan gradients or glowing neon borders.
- [ ] Zero glassmorphism (`backdrop-blur`) cards floating over empty backgrounds.
- [ ] Zero decorative sparkle icons, fake AI badges, or non-functional status dots.
- [ ] Zero unrequested KPI stat-card grids above simple forms/tables, and zero fake SVG sparklines.
- [ ] Zero entrance animations, floating hover lifts, `scale(0)` popups, or keyboard-shortcut animations.
