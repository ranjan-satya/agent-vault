# Curated Design & Interaction References

Persistent inspiration library extracted from vetted videos, repositories, and inspected sites.
**Mandatory Rule:** Whenever proposing UI design options, layout concepts, or micro-interaction choices to the user, consult this catalog (alongside the domain's **Flavor Selection Matrix** and `curated-components.md`) and anchor options to concrete references stored here.

---

## 1. Inspected Reference Sites & Design Libraries

| Reference | Access | Focus & Best Used For | Key Reusable Patterns Observed |
| :--- | :--- | :--- | :--- |
| [userinterface.wiki](https://www.userinterface.wiki) *(Raphael Salaja)* | **Free & Open** (37 Sandpack demos + `raphaelsalaja/userinterface-wiki`) | UI motion mechanics, `AnimatePresence`, spring vs. ease decisions, Laws of UX | Blur-to-sharp `[0.19, 1, 0.22, 1]` transitions, two-div `ResizeObserver` bounds animation, 24-icon morphing grid, side-by-side comparison cards |
| [interfacecraft.dev](https://www.interfacecraft.dev) *(Josh Puckett)* | **Gated / Paid Waitlist** (reopening Jan 2027; `/` & `/updates` public) | Tactile product craft, compound motion, interactive walkthroughs | Interactive fanned/stacked card deck (click-to-expand in-place), compound multi-property motion + timeline tuning (`DialKit`), `j`/`k` section-stepping walkthroughs |
| [threeui.com/saltmere](https://threeui.com/saltmere) *(Meng To)* | **Free Live Demo** (`MengTo/Skills` MIT snippets) | Atmospheric landing pages, tight-big/loose-small type, dark border glints | `Geist` (`400`, `-0.025em`) + `Geist Mono` (`>= 11px`) pairing, 4-color discipline, `1px` `mask-composite` gradient-border flashlight |
| [aiforui.dev](https://aiforui.dev) *(Emil Kowalski)* | **Public Reference** (`emilkowalski/skills` MIT) | Micro-interaction physics, zero-CLS UI engineering | Frequency decision matrix, `scale(0.95)` minimum entrance, origin-aware popovers, instant subsequent tooltips |
| [lawsofux.com](https://lawsofux.com) *(Jon Yablonski)* | **Free & Open** | Quantitative UX & cognitive ergonomics | Doherty Threshold (`<= 400ms`), Fitts's Law (`40–44px` hit areas), Hick's Law (progressive disclosure), Miller's Law, Postel's Law |
| [landdding.com](https://landdding.com) | **Free Gallery** | Curated landing pages tagged by section (hero, pricing, big footer) | Modern editorial/SaaS layout structures, Webflow/Framer composition patterns, oversized footer anchors |
| [recent.design](https://recent.design) | **Free Gallery** | Daily lightweight web & UI showcase | Fresh layout pacing, typography pairings, minimalist visual framing |
| [footer.design](https://footer.design) | **Free Gallery** | Website footers only | Minimal copyright strips, structured SaaS sitemaps, giant wordmark footers |
| [60fps.design](https://60fps.design) | **Free Gallery** | Frame-by-frame mobile & consumer UI motion | Gesture flows, sheet transitions, mobile micro-interaction timing (free gallery browsing) |
| [iconly.design](https://iconly.design) | **Free Gallery** | App, game, and web-app icon inspiration | Icon silhouettes, color contrast, mark composition for logo/icon concepts |
| [fontinlogo.com](https://fontinlogo.com) | **Free Lookup** *(ignore paid exports)* | Brand typography discovery | Identify font style vibes behind logos, then map to free Google Fonts / Fontshare equivalents (verify license before shipping) |

---

## 2. Named Interaction & Layout Patterns (Option Anchors)

Use these concrete patterns when offering distinct UI options to the user:

1. **Two-Div `ResizeObserver` Container Bounds** *(source: `userinterface.wiki/animating-container-bounds`)*
   - Measure an inner wrapper `div` with `ResizeObserver` (`useMeasure`) while animating the outer container's width/height (`bounds.width > 0 ? bounds.width : "auto"`, ~`50ms` catch-up delay) so dynamic content changes never snap or mount from `0`.
2. **Blur-to-Sharp Entrance & State Swap** *(source: `userinterface.wiki`)*
   - Pair `opacity: 0 -> 1`, `filter: blur(8px) -> blur(0px)`, and `scale: 0.95 -> 1` on `cubic-bezier(0.19, 1, 0.22, 1)` for smooth editorial state transitions and hero text reveals.
3. **Interactive Fanned Card Deck** *(source: `interfacecraft.dev`)*
   - Overlapping tilted category/feature cards that expand cleanly on click to reveal details in-place—great for showcasing 4–5 collections without vertical sprawl.
4. **Isolated Micro-Demo Comparison Card** *(source: `userinterface.wiki/demo/ease-vs-spring`)*
   - Dark-framed self-contained stage with a single primary trigger (`Animate` / toggle) showing Before vs. After or A vs. B behavior interactively.
5. **24-Icon Morphing Focal Badge** *(source: `userinterface.wiki/demo/morphing-icon-demo`)*
   - Compact icon selector grid driving a single focal morphing badge (`layoutId` / shared SVG path interpolation).
6. **Highlight Stick-Out Navigation Rows** *(source: Charles Liu 17 Polish Tips)*
   - Give hover/active row pills negative inline margin equal to their inline padding (`mx-[-10px] px-[10px]`) so text aligns cleanly on one straight edge without jumping sideways.
7. **Before / After Split Hero (`clip-path`)** *(source: Reel #11 `Dgq1SwyiTUR`)*
   - Draggable 2D vertical divider (`clip-path: inset(...)` + keyboard arrow support) wiping cleanly between two contrasting hero states (avoid clipping headlines mid-word when static).
8. **Cursor Spotlight / X-Ray Reveal** *(source: Reel #11 `Dgq1SwyiTUR`)*
   - Desktop fine-pointer `clip-path: circle()` spotlight (`@media (hover: hover)`) revealing an alternate/underneath schematic layer over a hero visual, paired with click-to-toggle accessibility and static fallback.
9. **Split-Flap Departure Headline** *(source: Reel #11 `Dgq1SwyiTUR`)*
   - Kinetic airport-board character flip on a focal hero keyword that settles cleanly once reached (renders target word immediately under `prefers-reduced-motion`).

---

## 3. Adding New References
- **General component micro-interactions** (e.g., toggle stretch-and-squash, tab-switcher pill slide) go into [motion-craft.md](./motion-craft.md) under **Standard Component Interaction Defaults** so they apply automatically wherever that component is built.
- **Hero/page aesthetic presets** become `flavor-<slug>.md` (Rules B & C).
- **External inspiration sites & named interactive patterns** go here so future design options always stay grounded.
