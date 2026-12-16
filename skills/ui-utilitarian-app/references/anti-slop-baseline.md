# Utilitarian App — Anti-Slop Baseline

Universal hygiene checklist for every `ui-utilitarian-app` project regardless of chosen flavor.

## 1. Typography & Hierarchy Checks
- [ ] **Font discipline:** Maximum 2 font families (1 UI sans + 1 monospace for IDs/code/numbers).
- [ ] **Readable floor:** Body/table text >= `13px` (`14px` default); micro-labels/badges >= `11px`.
- [ ] **Tabular numbers:** Every metric, timestamp, ID, percentage, and price uses `font-variant-numeric: tabular-nums`.
- [ ] **Clear weight ladder:** Distinguish page title, section header, field label, and body via at most 3 font weights and restrained size steps.

## 2. Spacing & Alignment Checks
- [ ] **Consistent 4px/8px rhythm:** Sibling cards, table cells, and toolbar controls share uniform padding and gaps.
- [ ] **Baseline alignment:** Toolbar inputs, selects, and buttons share the exact same height (`32px` or `36px`) and vertical baseline.
- [ ] **No orphan headers:** Every section title sits noticeably closer to its own content (`8–12px`) than to the preceding section (`24–32px`).
- [ ] **Overflow safety:** Test with 60-character names, `0` items, and `100+` items—zero horizontal page overflow or clipped buttons.

## 3. Contrast & Color Checks
- [ ] **WCAG AA contrast:** Body text >= `4.5:1` against its surface; large headings, icons, and active borders >= `3:1`.
- [ ] **Semantic restraint:** Reserve saturated accents for primary actions and status meaning (success, warning, danger). Neutral chrome (`zinc`/`slate`/`neutral`) carries 90% of the UI.
- [ ] **Focus visibility:** Keyboard `Tab` navigation shows an unmistakable `:focus-visible` ring on every interactive element.

## 4. Banned AI-Slop Tropes (Must Be Zero)
- [ ] Zero gratuitous purple-to-cyan gradients or glowing neon borders.
- [ ] Zero glassmorphism (`backdrop-blur`) cards floating over empty backgrounds.
- [ ] Zero decorative sparkle icons, fake AI badges, or non-functional status dots.
- [ ] Zero unrequested KPI stat-card grids above simple forms/tables, and zero fake SVG sparklines.
- [ ] Zero entrance animations, floating hover lifts, or bouncy spring transitions.
