# Layout Density & Utilitarian Ergonomics

Design rules for fast, scannable, high-density web and desktop applications.

## 1. Spatial Grid & Density Scale
- **Compact 4px base unit:** Use tight, consistent increments (`4px`, `8px`, `12px`, `16px`, `24px`). Avoid `py-24` hero-style padding inside app screens.
- **Pane discipline:** Split complex views into predictable zones: fixed navigation rail (`200–240px`), primary list/table canvas (`flex-1`), and optional contextual inspector (`320–400px`).
- **Information above the fold:** Toolbars, filters, and primary action buttons belong in a single `40–48px` header bar—not stacked across three rows.

## 2. Tables & Data Lists
- **Numeric alignment:** Always apply `font-variant-numeric: tabular-nums` and right-align numbers, currencies, counts, and durations.
- **Row height:** `36–44px` for dense operational tables; `48–56px` for two-line summary rows.
- **Sticky headers & horizontal safety:** Keep `thead` sticky on scrollable tables and constrain cell text with `truncate` + `title` attribute or popover rather than wrapping rows into uneven heights.
- **Zero-shift states:** Reserve stable column widths (`table-fixed` or explicit `minmax()` grid tracks) so sorting or live updates do not jitter columns.

## 3. Forms & Settings
- **Single-column default:** Keep forms single-column (`max-width: 560px`) unless pairing inherently coupled fields (e.g., `City` + `Postal Code`, `Min` + `Max`).
- **Labels above inputs & actionable errors:** Always place visible labels above inputs (never rely on placeholder-only labels). Pair helper text and inline validation errors directly beneath the field, wording errors to explain the exact fix (*"Enter a valid email"* over *"Invalid input"*).
- **Destructive separation:** Put `Delete`/`Revoke` at the opposite end of footers (`margin-inline-end: auto`) away from `Cancel` and `Save`.
- **Feedback, step anchors & 3-part empty states:** Anchor primary CTAs consistently across steps/views (`Step X of Y`), mark selected option cards with checkmarks + borders (never color alone), and preserve scroll position on back navigation to long lists/grids. Disable submit only during active requests (fixed-width inline spinner), or show a concise nearby reason whenever any action is disabled/gated; support `Cmd/Ctrl+Enter` for submit and `Esc` to dismiss. Every empty state shows what is empty, one line explaining why, and one context-specific next-action CTA button.
