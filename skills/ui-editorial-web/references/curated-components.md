# Curated Editorial Components

Structured catalog for reusable 21st.dev, YouTube, and Instagram Reel UI components curated for `ui-editorial-web`.

## Storage Rules
1. Keep entries concise: store **what makes it work**, dependencies, and clean minimal TSX/CSS—never paste entire design-system boilerplate.
2. Only store components that respect `ui-editorial-web` constraints (no scroll-jacking, no WebGL bloat, `prefers-reduced-motion` safe).
3. Tag each component with clear `Category` and `Dependencies` so future lookups are fast.

---

## Entry Template

```markdown
### <Component Name>
- **Category:** `<Hero | Bento | Navigation | Card | Diagram | Typography | Footer>`
- **Source:** `<21st.dev / Reel / YouTube URL>`
- **Media Ref:** `<inbox-media/filename.png or N/A>`
- **Dependencies:** `<e.g. motion/react, lucide-react, Tailwind v4>`
- **Why It Works:** `<1-2 sentences on spacing, motion curve, or interaction detail>`
- **Customization Notes:** `<Tokens, props, or reduced-motion adjustments>`

\`\`\`tsx
// Minimal, production-ready snippet
\`\`\`
```

---

## Saved Components

<!-- Add curated entries below using the Entry Template above. -->

### Gradient Border Flashlight
- **Category:** `Card`
- **Source:** `https://github.com/MengTo/Skills/tree/main/agent-skills/web-design/gradient-border-flashlight` (`https://threeui.com/saltmere`)
- **Media Ref:** `N/A`
- **Dependencies:** `Vanilla CSS + TypeScript/JS (zero WebGL)`
- **Why It Works:** Tracks pointer coordinates once at document level (`requestAnimationFrame`) and writes **unclamped** `--fx`/`--fy` CSS pixels to nearby visible cards, so a single radial rim glow (`1px` `mask-composite: exclude`) seamlessly illuminates facing card borders across narrow gutters.
- **Customization Notes:** Keep overlay `pointer-events: none` + `aria-hidden="true"`, skip decorative glow layers on touch (`@media (hover: hover)`) and `forced-colors`, and drop transition timing under `prefers-reduced-motion: reduce`.

```css
.flashlight-card { position: relative; }
.flashlight-card::after {
  content: "";
  position: absolute;
  inset: 0;
  border-radius: inherit;
  padding: 1px;
  pointer-events: none;
  background: radial-gradient(255px circle at var(--fx, -999px) var(--fy, -999px), rgba(147, 197, 253, 0.55), transparent 70%);
  -webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
  -webkit-mask-composite: xor;
  mask-composite: exclude;
  opacity: var(--fo, 0);
  transition: opacity 180ms ease-out;
}
@media (hover: none), (prefers-reduced-motion: reduce), (forced-colors: active) {
  .flashlight-card::after { display: none; }
}
```

```ts
// Compute unclamped coords so adjacent borders catch light across gaps:
const x = pointer.x - rect.left;
const y = pointer.y - rect.top;
const dx = Math.max(0, -x, x - rect.width);
const dy = Math.max(0, -y, y - rect.height);
const lit = Math.hypot(dx, dy) < 255;
card.style.setProperty("--fo", lit ? "1" : "0");
if (lit) {
  card.style.setProperty("--fx", `${x}px`);
  card.style.setProperty("--fy", `${y}px`);
}
```
