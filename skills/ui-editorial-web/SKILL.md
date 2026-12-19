---
name: ui-editorial-web
description: >-
  Editorial web design, motion, and interactive diagram system.
  USE WHEN building personal portfolios, product landing pages, storytelling case
  studies, subtle micro-interactions, Lenis smooth scroll, or interactive SVG
  diagrams.
  DO NOT USE WHEN building functional app screens, dashboards, tables, forms,
  video editing/Remotion pipelines, or static marketing posters.
---

# UI Editorial Web

Craft restrained, high-craft editorial web experiences with intentional typography, tactile micro-interactions, smooth scrolling, and clear interactive diagrams.

## Non-Negotiable Constraints

- **One-Flavor Isolation Rule:** Load **at most ONE** `flavor-*.md` file per task alongside [anti-slop-baseline.md](./references/anti-slop-baseline.md). **Never** blend multiple flavors together unless the user explicitly asks for multiple design options—in which case generate distinct variants mapped 1-to-1 to separate flavors (e.g., Option A = `flavor-editorial-journal`, Option B = `flavor-bento-saas`).
- **Always Ground Options in Stored References:** Whenever presenting UI/layout/interaction options to the user, read [design-references.md](./references/design-references.md) and anchor every option to stored inspiration sites/patterns.
- **Standard Component Motion Defaults:** Whenever building standard interactive components (buttons, popovers, tooltips, nav highlight rows, dynamic-bounds containers, toggles, tab switchers), apply their default interaction rules in [motion-craft.md](./references/motion-craft.md) automatically.
- **Ban scroll-jacking:** Never override native scrollbar physics with step-snapping traps or locked scroll sections.
- **2D-First + Explicit 3D Gate:** Suggest clean **2D options first** (`design-references.md` + one `flavor-*.md`). Never inject 3D/WebGL unasked; when 3D perspective tilt or WebGL would genuinely elevate a hero, ask the user for opt-in confirmation before loading [opt-in-3d-hero.md](./references/opt-in-3d-hero.md).
- **60fps & reduced-motion discipline:** Gate non-essential motion behind `prefers-reduced-motion: reduce`; animate only GPU-composited properties (`transform`, `opacity`, `clip-path`, SVG `stroke-dashoffset`).

## Flavor Selection Matrix (Pick At Most ONE)

| Flavor File | Status | Vibe & Best For | Load Condition |
| :--- | :--- | :--- | :--- |
| [flavor-editorial-journal.md](./references/flavor-editorial-journal.md) | `active` | Serif-led essay/portfolio, warm paper/ink contrast, generous whitespace | Portfolios, founder letters, case studies, writing-first sites |
| [flavor-bento-saas.md](./references/flavor-bento-saas.md) | `active` | Modular bento grid, crisp 1px hairlines, interactive product/API diagrams | Developer tools, SaaS launch pages, technical product showcases |
| [flavor-image-first-grid.md](./references/flavor-image-first-grid.md) | `active` | Full-bleed photographic/media stage, dark scrims, quiet guide rails | Studio showcases, atmospheric/cinematic product landing pages |

*(Never load an `archived` flavor unless the user explicitly names it.)*

## Reference Routing Table

Read technical references **ONLY** when the sub-task requires them:

| Sub-Task | Reference File | Load Condition |
| :--- | :--- | :--- |
| Baseline hygiene, contrast, CLS & typography floor | [anti-slop-baseline.md](./references/anti-slop-baseline.md) | **Always** load for any editorial web task |
| Stored inspiration sites & named interaction patterns | [design-references.md](./references/design-references.md) | **Always** load when proposing design options or choosing visual/interaction patterns |
| Visual concepts first, `design.md` spec lock & layered polish | [pictures-first-workflow.md](./references/pictures-first-workflow.md) | Starting a visually high-stakes landing page from scratch |
| Easing curves, spring physics, durations & perf cheatsheet | [motion-craft.md](./references/motion-craft.md) | Task includes UI micro-interactions, popovers, drawers, or transitions |
| Smooth scroll, Motion integration, reveal curves | [lenis-motion.md](./references/lenis-motion.md) | Task uses Lenis, Motion/Framer Motion, or scroll reveals |
| Interactive diagrams, animated paths, schematics | [interactive-svg.md](./references/interactive-svg.md) | Task includes interactive or animated SVG diagrams |
| Opt-in CSS 3D cursor tilt or Three.js WebGL hero | [opt-in-3d-hero.md](./references/opt-in-3d-hero.md) | **ONLY after** proposing 2D options and user explicitly opts into 3D |
| Reusable hero, bento, card, or nav snippets | [curated-components.md](./references/curated-components.md) | Task needs or saves a 21st.dev / Reel component snippet |

## Execution Workflow

1. **Select ONE flavor + baseline:** Read `anti-slop-baseline.md` and pick **one** matching `flavor-*.md` from the Flavor Selection Matrix (default to `flavor-editorial-journal.md` for narrative sites or `flavor-bento-saas.md` for product sites if unspecified).
2. **Load needed technical refs:** Consult the Reference Routing Table only for active needs (`lenis-motion.md`, `interactive-svg.md`, `curated-components.md`).
3. **Verify:** Check mobile & desktop viewports, `prefers-reduced-motion`, zero layout shift (CLS), and clean keyboard navigation.
