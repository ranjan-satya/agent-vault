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

## 4. Performance & Zero-Jank Rules
- Animate only `transform`, `opacity`, `clip-path`, or SVG `stroke-dashoffset`. Never write `transition: all`—list exact properties.
- Keep animated `blur()` under `20px`.
- Drive high-frequency pointer/scroll updates via `useSpring` or `ref.current.style`, never React `useState` per frame.
- **Zero interaction CLS:** Reserve space for dynamic labels (`Save` -> `Saving…`), validation errors, and async banners so interactive buttons never shift before a click.

## 5. Editorial Choreography & Single Signature Moment
- **One hero moment per page:** Give the page **one** memorable entrance/interaction; keep subsequent section lines, borders, and reveals quiet.
- **Word-by-word reveal cadence:** When revealing hero headlines word by word (`opacity: 0 -> 1`, `translateY(10px -> 0)` + optional subtle `<= 8px` blur), use `40–90ms` stagger per word (`~500ms` `ease-out`, zero bounce) and render flat/instant when `prefers-reduced-motion: reduce` is active.
