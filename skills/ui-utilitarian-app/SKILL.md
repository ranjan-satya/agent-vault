---
name: ui-utilitarian-app
description: >-
  Clean, minimal, fast, single-purpose web and desktop application UI system.
  USE WHEN building functional app screens, forms, data tables, settings pages,
  CRMs, admin tools, or dense keyboard-first workflows with zero decorative
  animation.
  DO NOT USE WHEN building landing pages, personal portfolios, storytelling case
  studies, video/Remotion pipelines, or static marketing posters.
---

# UI Utilitarian App

Design and implement fast, predictable, high-density application interfaces where legibility, keyboard speed, and data clarity beat decoration.

## Non-Negotiable Constraints

- **One-Flavor Isolation Rule:** Load **at most ONE** `flavor-*.md` file per task alongside [anti-slop-baseline.md](./references/anti-slop-baseline.md). **Never** blend multiple flavors together unless the user explicitly asks for multiple design options—in which case generate distinct variants mapped 1-to-1 to separate flavors (e.g., Option A = `flavor-linear-dense`, Option B = `flavor-swiss-tabular`).
- **Zero decorative animation (Tactile defaults allowed):** No entrance staggers, floating cards, parallax, Lenis smooth scroll, magnetic CTAs, liquid sloshes, or animation on `100+/day` keyboard shortcuts (`Cmd+K`, `j/k` rows). Shared interactive controls (`Toggle`, `Tab pill`, `Hold-to-confirm`, `Button-to-progress`, `Origin-aware menu`, `Skeleton handoff`, `Search expand`) **do** apply crisp **`App + Editorial`** defaults from [motion-craft.md](../ui-editorial-web/references/motion-craft.md).
- **Data-first hierarchy:** Use `tabular-nums` for numeric columns/timestamps, truncate long strings with accessible tooltips/titles, and preserve predictable scanlines.
- **State resilience:** Every action must handle loading, empty, error, and overflow states without shifting layout.

## Flavor Selection Matrix (Pick At Most ONE)

| Flavor File | Status | Vibe & Best For | Load Condition |
| :--- | :--- | :--- | :--- |
| [flavor-linear-dense.md](./references/flavor-linear-dense.md) | `active` | Keyboard-first split panes, 1px hairline chrome, neutral dark/light workspace | Issue trackers, developer consoles, CRMs, command-palette apps |
| [flavor-swiss-tabular.md](./references/flavor-swiss-tabular.md) | `active` | High-contrast Swiss grid, crisp light surface, strict table & form precision | Financial/ledger tables, admin settings, operational forms |

*(Never load an `archived` flavor unless the user explicitly names it.)*

## Reference Routing Table

Read technical references **ONLY** when the sub-task requires them:

| Sub-Task | Reference File | Load Condition |
| :--- | :--- | :--- |
| Baseline hygiene, contrast, spacing & banned tropes | [anti-slop-baseline.md](./references/anti-slop-baseline.md) | **Always** load for any utilitarian app task |
| Tables, forms, settings, panes, density, shortcuts | [layout-density.md](./references/layout-density.md) | Structuring dense layouts, multi-pane views, tables, or forms |
| Shared `App + Editorial` tactile component micro-interactions | [motion-craft.md](../ui-editorial-web/references/motion-craft.md) | **Always** load when building interactive toggles, tabs, menus, search inputs, progress buttons, skeletons, or destructive hold actions (apply Sections 1, 2, 4 & `App + Editorial` rows in Section 6 only) |
| Stored inspiration sites & interaction pattern index | [design-references.md](../ui-editorial-web/references/design-references.md) | **Always** load when offering distinct UI/layout options to the user |

## Execution Workflow

1. **Select ONE flavor + baseline:** Read `anti-slop-baseline.md` and pick **one** matching `flavor-*.md` from the Flavor Selection Matrix (default to `flavor-linear-dense.md` for multi-pane workspaces or `flavor-swiss-tabular.md` for form/table tools if unspecified).
2. **Load layout & shared tactile defaults:** Read `layout-density.md` for tables/forms/panes, and apply `App + Editorial` component defaults from `motion-craft.md` Section 6 (skipping `Editorial / Consumer only` rows and `100+/day` shortcuts).
3. **Build with explicit states:** Implement skeleton handoff/loading, empty, validation-error, and 60-char overflow states in the first pass.
4. **Audit:** Run every check in `anti-slop-baseline.md` before finishing.
