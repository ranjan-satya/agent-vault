# Utilitarian App — Anti-Slop Baseline

Universal hygiene checklist for every `ui-utilitarian-app` project regardless of chosen flavor (includes distilled craft checks from `jakubkrehel/skills`, `emilkowalski/skills`, and `tastemaker`).

## 1. Typography & Hierarchy Checks
- [ ] **Font discipline:** Maximum 2 font families (1 UI sans + 1 monospace for IDs/code/numbers). Weight `>= 400` below `18px` (no thin small text).
- [ ] **Readable floor & mobile inputs:** Body/table text `>= 13px` (`14px` default); micro-labels `>= 11px`; inputs `>= 16px` on mobile to prevent iOS Safari auto-zoom.
- [ ] **Unitless line-height, wrapping & baseline:** `1.2–1.3` headings, `1.5–1.6` body (`1.4+` on 3+ line cells, `55ch–70ch` max measure on prose/helper blocks); `text-wrap: balance` on short titles, `text-wrap: pretty` on descriptions, `overflow-wrap: break-word` on IDs/URLs; `align-items: baseline` when mixing font sizes on one line (`$24 /mo`).
- [ ] **Tabular & slashed numbers:** Every metric, timestamp, counter, percentage, and price uses `tabular-nums`; access codes, keys, and tokens use `slashed-zero`.
- [ ] **Sentence-case, errors & disabled hints:** UI labels use sentence case; buttons fit on one line (`whitespace-nowrap`), start with a verb (*"Save changes"*, *"Pay $48.00"*), and never use bare *"Submit"*, *"OK"*, *"Continue"*, *"Yes"*, or *"Confirm"*. Explain why when a button is disabled, and phrase validation errors as actionable fixes (*"Enter a valid email"* over *"Invalid input"*).

## 2. Spacing, Geometry & Overflow Checks
- [ ] **Consistent 4px/8px rhythm & concentric radii:** Uniform gaps; nested surfaces (`<= 24px` padding) follow `outerRadius = innerRadius + padding + borderWidth`.
- [ ] **Button sizing, baseline & destructive separation:** Button height `~ 2 × 1.4 × font-size` with `2:1` side-to-top padding (`-2px` on icon side); `Delete` separated from `Save`/`Cancel` at the opposite footer end (`margin-inline-end: auto`).
- [ ] **Consistent icons, overflow & sticky scroll safety:** Stick to **one icon family & stroke weight** across the app (optically aligned with `flex-shrink: 0`), plus `min-width: 0` on text flex children, `minmax(0, 1fr)` on grid tracks, `isolation: isolate` on stacked elements faded as one group, negative inline margin on row highlights so text stays aligned, `scroll-padding-block-start` on sticky-header containers, `overscroll-behavior: contain` on scrollable dialogs/menus.
- [ ] **No orphan headers, border restraint & zero interaction CLS:** Group with whitespace before adding `1px` borders around every card/group; section titles sit closer to their content (`8–12px`) than the prior section (`24–32px`); dynamic labels (`Save` -> `Saving…`) and validation errors never shift adjacent buttons.

## 3. Pairwise Contrast, Color & Accessibility Checks
- [ ] **Hue-consistent neutrals & pairwise WCAG AA:** Tint neutral grays consistently toward one hue (no mixed warm/cool or flat grays); keep all shades of a scale on the same hue; tone down brand chroma `20–30%` in dark mode. Verify *every rendered pairing* (`>= 4.5:1` text, `>= 3:1` large text and component boundaries/focus rings). On colored fills, use white or a dark shade from that fill's own scale—never pure black.
- [ ] **Semantic restraint, 3-layer shadows & non-color cues:** Neutral chrome carries 90% of UI; fill at most **one** primary action per view; stack 3 small shadow layers (tinted on color); pair status colors (`>= 15°` from accent hue) and selected option cards with explicit words, checkmarks, or borders—never color alone.
- [ ] **Hit areas & keyboard/focus:** Visible `:focus-visible` ring on every control; native `<button>`/`<a href>` over clickable `<div>`; `>= 24x24px` hit target (`40–44px` via pseudo-element where feasible); `@media (hover: hover)` for hover-only styles; `100svh` (static) / `100dvh` (keyboard-aware bottom chrome) instead of `100vh`.

## 4. Banned AI-Slop Tropes (Must Be Zero)
- [ ] Zero gratuitous purple-to-cyan gradients, sourceless blurry hero glows, or glowing neon borders.
- [ ] Zero glassmorphism (`backdrop-blur`) cards floating over empty backgrounds.
- [ ] Zero decorative sparkle icons, fake AI badges, redundant filler labels/badges above obvious sections, arrows (`→`) on every button, colored left-border callout clichés, or pulsing non-functional status dots.
- [ ] Zero unrequested KPI stat-card grids (or fabricated `99.99%` metrics), 3-icon-cards-in-a-row rows, wrapping everything in cards, or fake SVG sparklines.
- [ ] Zero entrance animations, floating hover lifts, `scale(0)` popups, or keyboard-shortcut animations.
