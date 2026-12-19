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

## 5. Editorial Choreography & Single Signature Moment
- **One hero moment per page:** Give the page **one** memorable entrance/interaction; keep subsequent section lines, borders, and reveals quiet.
- **Word-by-word reveal cadence:** When revealing hero headlines word by word (`opacity: 0 -> 1`, `translateY(10px -> 0)` + optional subtle `<= 8px` blur), use `40–90ms` stagger per word (`~500ms` `ease-out`, zero bounce) and render flat/instant when `prefers-reduced-motion: reduce` is active.

## 6. Standard Component Interaction Defaults (Always Apply)

Unlike macro hero/page aesthetics (which belong to **isolated flavors**), component-level micro-interactions below apply **by default whenever that component is added** to an interactive UI (respecting `prefers-reduced-motion` and skipping animation on 100+/day utilitarian keyboard shortcuts):

| Component | Mandatory Interaction Default |
| :--- | :--- |
| **Buttons / Pressables** | `transform: scale(0.97)` on `:active` (`100–160ms` `--ease-out`), `whitespace-nowrap` single-line label |
| **Popovers / Menus** | Origin-aware (`transform-origin: var(--transform-origin)`), enter from `scale(0.95); opacity: 0` (`150–250ms` `--ease-out`); modals stay `transform-origin: center` |
| **Tooltips** | Initial hover delay; adjacent tooltips open **instantly** (`0ms` delay/animation) while one is already open |
| **Nav / List Highlight Rows** | Negative inline margin matching inline padding (`margin-inline: -10px; padding-inline: 10px`) so the highlight sticks out and text never shifts sideways |
| **Dynamic Bounds Containers** | Two-div `ResizeObserver` (`useMeasure`) wrapping outer container (`bounds.width > 0 ? bounds.width : "auto"`) so height/width changes glide smoothly |
| **Scrollable Drawers / Dialogs** | `overscroll-behavior: contain` + `--ease-drawer` (`200–350ms`) |
| **Tab Switchers / Indicators** | Animate `position + width` together (`layoutId` shared pill/underline, `spring` with zero bounce) so the active highlight glides smoothly |
| **Number Counters** | Smooth count-up / digit transition paired with `font-variant-numeric: tabular-nums` so numbers never jitter horizontally |
| **Icon Swaps / Morphs** | Animate in-place inside one cell (`rotate ±45°`, `200–300ms` `--ease-out`, or `scale + <= 2px blur` spring) instead of an abrupt cut |
| **Expanding Action Buttons** | Reveal secondary label cleanly on both `hover` and `:focus-visible` so keyboard users get the full label |
| **Multi-Step / Wizard Flows** | `direction`-aware slide (`Forward` enters from right, `Back` enters from left) |
| **Sortable Lists, Drag & Undo** | Spatial FLIP / `layout` row reordering (`<= 200ms`; skip in 100+/day utilitarian tables), live sibling displacement during drag, and animated Undo returning deleted items to their exact original slot |
| **Magnetic CTAs *(Editorial only)*** | Subtle pointer lean (`max offset <= 10px`, desktop `@media (hover: hover) and (pointer: fine)` only); **never** use on utilitarian/form buttons |
| **Toggle Switches** | *(Add dedicated spring / stretch-and-squash defaults here when curated from upcoming Reels)* |
