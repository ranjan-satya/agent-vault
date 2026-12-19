# Motion Craft & Performance Blueprint

Production micro-interaction, easing, spring physics, and zero-jank rules (distilled from `emilkowalski/skills`: `emil-design-eng`, `performance-cheatsheet`, `fix-layout-shift`).

## 1. Frequency Decision Framework (Should It Animate?)
| Interaction Frequency | Motion Rule |
| :--- | :--- |
| **100+ times/day** (keyboard shortcuts, command palette toggle) | **No animation. Ever.** Animation adds perceived lag. |
| **Tens of times/day** (hover states, list navigation) | Instant or ultra-fast opacity/color (`<= 150ms`). |
| **Occasional** (modals, drawers, toasts, popovers) | Purposeful `ease-out` entrance (`150–300ms`; drawers up to `500ms`). |
| **Rare / explanatory** (onboarding, product feature demo) | Story-driven choreography permitted. |

## 2. Easing Curves & Duration Caps
Never use built-in weak CSS easings, and **never use `ease-in` for UI entrances** (it delays initial movement right when the user is watching):
```css
--ease-out: cubic-bezier(0.23, 1, 0.32, 1);      /* Entrances, exits, UI feedback */
--ease-in-out: cubic-bezier(0.77, 0, 0.175, 1); /* On-screen movement / morphing */
--ease-drawer: cubic-bezier(0.32, 0.72, 0, 1);   /* Sheet / drawer slides */
```
- **Button press feedback:** `100–160ms` (`transform: scale(0.97)` on `:active`).
- **Tooltips & small popovers:** `125–200ms` (skip delay & animation on adjacent tooltips once one is open).
- **Dropdowns & selects:** `150–250ms` (`<= 300ms` hard cap for standard UI controls).
- **Asymmetric exits:** Keep UI exits `~30%` shorter than entrances (e.g., `120–160ms` exit vs. `180–250ms` enter) — nobody wants to watch chrome leave.

## 3. Component & Spring Physics
- **Never animate from `scale(0)`:** Start entrances at `transform: scale(0.95); opacity: 0`.
- **Origin-aware popovers:** Scale popovers/menus from their trigger (`transform-origin: var(--transform-origin)`); keep modals centered (`transform-origin: center`).
- **Interruptible gestures:** Use springs (`{ type: "spring", duration: 0.5, bounce: 0.2 }` — keep bounce `0.1–0.3` max) for draggable/interruptible UI so reversing mid-flight preserves velocity.
- **Scroll containment:** Apply `overscroll-behavior: contain` on scrollable drawers, menus, and dialogs.

## 4. Performance, Group Fades & Zero-Jank Rules
- **24fps minimum floor (`60fps` target):** Never ship choppy `< 24fps` step/frame motion. Animate only `transform`, `opacity`, `clip-path`, or SVG `stroke-dashoffset`. Never write `transition: all`—list exact properties.
- **Fade overlaps as ONE group:** When fading overlapping elements (avatar stacks, layered badges), wrap them with `isolation: isolate` and animate `opacity` on the parent—never per-child opacity, which exposes internal overlaps.
- Keep animated `blur()` under `20px`.
- Drive high-frequency pointer/scroll updates via `useSpring` or `ref.current.style`, never React `useState` per frame.
- **Zero interaction CLS:** Reserve space for dynamic labels (`Save` -> `Saving…`), validation errors, and async banners so interactive buttons never shift before a click.

## 5. Editorial Choreography & Single Signature Moment *(Editorial / Consumer only)*
- **One hero moment per page:** Give the page **one** memorable entrance/interaction; keep subsequent section lines, borders, and reveals quiet.
- **Word-by-word reveal cadence:** When revealing hero headlines word by word (`opacity: 0 -> 1`, `translateY(10px -> 0)` + optional subtle `<= 8px` blur), use `40–90ms` stagger per word (`~500ms` `ease-out`, zero bounce) and render flat/instant when `prefers-reduced-motion: reduce` is active.
- **Guarded showcase expressiveness:** Only on rare/consumer moments (never in utilitarian apps or dense tables), use **`30–50ms` list-row staggers** (capped to first `4–5` visible rows, zero scroll-fade repetition), **subtle anticipation wind-up** before hero/send launches, **follow-through** where card details settle `30–60ms` behind the outer container, and **curved arc trajectories** (separate X/Y easings) for diagonal fly-to-target/cart animations.

## 6. Standard Component Interaction Defaults (Always Apply)

Unlike macro hero/page aesthetics (which belong to **isolated flavors**), component-level micro-interactions below apply **automatically whenever that component is added** to an interactive UI (respecting `prefers-reduced-motion` and skipping animation on `100+/day` keyboard shortcuts). Rows tagged **`App + Editorial`** also apply in `ui-utilitarian-app`; rows tagged **`Editorial / Consumer only`** must stay out of dense utilitarian workflows:

| Component | Scope | Mandatory Interaction Default |
| :--- | :--- | :--- |
| **Buttons / Pressables** | `App + Editorial` | `transform: scale(0.97)` on `:active` (`100–160ms` `--ease-out`), `whitespace-nowrap` single-line label |
| **Toggle Switches** | `App + Editorial` | **Toggle squash:** Thumb stretches subtly horizontally during slide (`scaleX` ~`1.15–1.25` via spring/keyframes), then settles round on landing (`<= 220ms`; instant/opacity swap under `prefers-reduced-motion`) |
| **Tab Switchers / Pills** | `App + Editorial` | **Tab pill glide:** Shared `layoutId` pill moves its leading edge slightly ahead of its trailing edge (asymmetric edge spring / `position + width`) so the pill glides and settles cleanly without overshoot |
| **Hold-to-Confirm Destructive Actions** | `App + Editorial` | **Safety fill-and-drain:** Press-and-hold (pointer + `Space`/`Enter`) fills a progress track (`600ms–1.2s`); releasing early smoothly drains the fill back cleanly with zero destructive trigger |
| **Skeleton Handoff** | `App + Editorial` | **Shimmer-to-content reveal:** Transition from shimmer into real loaded content via smooth crossfade / clip reveal with zero layout shift (`CLS = 0`) instead of an abrupt DOM pop |
| **Button to Progress** | `App + Editorial` | **Inline bar morph:** Action button (`Upload`/`Export`) smoothly morphs into a bounded progress track (`tabular-nums` `%`), holds brief confirmation, then returns cleanly without shifting siblings |
| **Popovers / Origin-Aware Menus** | `App + Editorial` | **Origin-aware grow:** Grow from the clicked trigger (`transform-origin: var(--transform-origin)`), enter from `scale(0.95); opacity: 0` (`150–250ms` `--ease-out`); modals stay `transform-origin: center` |
| **Search Expand** | `App + Editorial` | **Icon-to-field unroll:** Clicking or pressing `⌘K` smoothly unrolls the search icon horizontally into an input pill (`position: relative` / reserved slot so header neighbors never jump) |
| **Tooltips** | `App + Editorial` | Initial hover delay; adjacent tooltips open **instantly** (`0ms` delay/animation) while one is already open |
| **Nav / List Highlight Rows** | `App + Editorial` | Negative inline margin matching inline padding (`margin-inline: -10px; padding-inline: 10px`) so the highlight sticks out and text never shifts sideways |
| **Dynamic Bounds Containers** | `App + Editorial` | Two-div `ResizeObserver` (`useMeasure`) wrapping outer container (`bounds.width > 0 ? bounds.width : "auto"`) so height/width changes glide smoothly |
| **Scrollable Drawers / Dialogs** | `App + Editorial` | `overscroll-behavior: contain` + `--ease-drawer` (`200–350ms`) |
| **Number Counters** | `App + Editorial` | Smooth count-up / digit transition paired with `font-variant-numeric: tabular-nums` so numbers never jitter horizontally |
| **Icon Swaps / Morphs** | `App + Editorial` | Animate in-place inside one cell (`rotate ±45°`, `200–300ms` `--ease-out`, or `scale + <= 2px blur` spring) instead of an abrupt cut |
| **Expanding Action Buttons** | `App + Editorial` | Reveal secondary label cleanly on both `hover` and `:focus-visible` so keyboard users get the full label |
| **Multi-Step / Wizard Flows** | `App + Editorial` | `direction`-aware slide (`Forward` enters from right, `Back` enters from left) paired with a connected progress track filling dynamically between completed steps |
| **Live Input Validation** | `App + Editorial` | Update password/rule checklists (`12+ chars`, number, symbol, strength bar) live as the user types instead of hiding until submit, with reserved space so layout never shifts |
| **Swipe-to-Action Lists** | `App + Editorial` | Progressively reveal trailing row actions proportional to horizontal drag distance before snap threshold (`drag -> reveal -> snap`) for touch/trackpad lists |
| **Selection-Aware Floating Toolbar** | `App + Editorial` | Anchor rich-text formatting toolbars (`B I 🔗`) directly above active `Selection` bounding rect (`scale(0.95) -> 1`, viewport-edge clamped) |
| **Multi-Selection Drag Stack** | `App + Editorial` | When dragging multiple selected items, visually gather cards into a single tilted stack with a numeric count badge toward drop zones |
| **Last-Item Empty-State Handoff** | `App + Editorial` | Collapse exiting final item smoothly (`~200ms`) before rising the 3-part empty state (`~220ms`) in its place instead of an abrupt pop |
| **Sortable Lists, Drag & Undo** | `App + Editorial` | Spatial FLIP / `layout` row reordering (`<= 200ms`; skip in `100+/day` dense tables), live sibling displacement during drag, and animated Undo returning items to their original slot |
| **Error Input Shake** | `App + Editorial` | Horizontal `translateX` dampened shake (`0, -10, 10, -6, 6, -3, 0px`, `~360ms`) paired with red border + accessible error text on invalid submit (static highlight under `prefers-reduced-motion`) |
| **CSS Accordions (`height: auto`)** | `App + Editorial` | Enable `:root { interpolate-size: allow-keywords }` (`overflow: clip`, `250ms` `--ease-in-out`) for smooth zero-JS `height: 0 -> auto` disclosures with clean fallback (accordion toggles only, never continuous scroll) |
| **Theme Switching** | `App + Editorial` | Default to instant swap (`.theme-switching * { transition: none !important }` for 1–2 frames) so surfaces update atomically; optionally use `document.startViewTransition` circular `clip-path` expanding from the toggle center on explicit user clicks (`prefers-reduced-motion` falls back to instant) |
| **Magnetic CTAs *(2-layer lean)*** | `Editorial / Consumer only` | Outer button leans toward pointer (`max offset <= 10px`) and inner label leans slightly further (`~1.2–1.4×` shell offset, bounded inside padding) on desktop fine pointers only (`@media (hover: hover) and (pointer: fine)`) |
| **Velocity Tilt *(Slider bubble)*** | `Editorial / Consumer only` | Floating dragged slider value bubble tilts smoothly proportional to drag speed (`useVelocity` + `useSpring` clamped `±12–15°`, `transform-origin: bottom center`) |
| **Liquid Heart *(Micro-delight)*** | `Editorial / Consumer only` | Favorite/like heart fills with a brief sloshing liquid wave and settles cleanly (never use on utilitarian SaaS buttons) |
| **Carousel / List Elastic Overscroll** | `Editorial / Consumer only` | Asymptotic overdrag resistance past custom carousel or bounded list ends (`over = Math.max(0, pull - 12); offset = 64 * (over / (over + 150))`) with spring return on release; never hijack native page scroll |
| **Particle Burst *(Celebration)*** | `Editorial / Consumer only` | Subtle `~360ms` micro-particle burst for consumer milestone or onboarding completions only; **never** attach to routine SaaS/CRM checkboxes |
