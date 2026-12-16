# Interactive SVG Blueprint

Use lightweight inline SVGs for architecture diagrams, editorial explainers, and interactive case-study schematics.

## 1. Architecture & Scaling Rules
- **Explicit `viewBox` + aspect ratio:** Always define `viewBox="0 0 W H"` and omit hardcoded pixel `width`/`height` attributes (size via CSS container) so diagrams scale crisply across viewports.
- **Semantic grouping:** Wrap logical nodes in `<g id="...">`, keep text in real `<text>` elements (never outlined paths) so labels stay sharp and selectable.
- **CSS variable theming:** Bind strokes/fills to CSS custom properties (`stroke="currentColor"`, `var(--diagram-accent)`) so dark/light themes adapt automatically.

## 2. Interaction & Accessibility Rules
- **Keyboard-focusable nodes:** Interactive SVG nodes must use `tabIndex={0}`, `role="button"` (or wrap `<button>` triggers around overlays), clear `:focus-visible` outlines, and `aria-label` / `<title>`.
- **Generous hit targets:** Overlay an invisible `<rect>` or `<circle>` with `fill="transparent"` and `pointer-events="all"` (`>= 32x32` viewBox units) on thin connectors or small nodes.
- **State clarity:** Highlight active paths by dimming inactive siblings (`opacity: 0.25`) rather than flashing bright neon colors.

## 3. Path Animation & Reduced Motion
- **Stroke-draw effect:** Use `pathLength="1"` on `<path>` / `<line>` so `strokeDasharray="1"` and `strokeDashoffset` animate cleanly without measuring `getTotalLength()`.
- **Reduced motion fallback:** Under `@media (prefers-reduced-motion: reduce)`, disable dash animations and render the final state immediately (`stroke-dashoffset: 0`).
- **Avoid heavy DOM churn:** Keep interactive SVGs under ~250 nodes; do not animate SVG filters (`feGaussianBlur`, `feTurbulence`) per frame.
