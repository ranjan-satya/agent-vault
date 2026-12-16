---
name: brand-marketing-assets
description: >-
  Static brand visuals, launch posters, and typographic marketing layouts.
  USE WHEN creating launch posters, social media graphics, OpenGraph (OG) cards,
  event flyers, or typographic promotional layouts.
  DO NOT USE WHEN building interactive web or desktop application UIs, smooth
  scroll websites, or video/Remotion animations.
---

# Brand & Marketing Assets

Create high-impact static visual assets—launch posters, OpenGraph cards, and social graphics—driven by clear typographic hierarchy, disciplined grids, and intentional negative space.

## Non-Negotiable Constraints

- **One focal point per asset:** Every graphic must have a single unmistakable primary message; never compete two hero headlines or pack a full feature list onto one card.
- **Platform safe zones:** Respect OpenGraph (`1200x630`), social feed crops, and device notch/UI overlays so key typography is never clipped.
- **Legible at thumbnail scale:** Headline copy must remain readable when scaled down to `300px` wide.
- **No app chrome clutter:** Avoid fake browser bars, tiny unreadable UI screenshots, or generic stock gradients unless they serve the core visual metaphor.

## Reference Routing Table

Read files in `references/` **ONLY** when the current sub-task matches the condition below:

| Sub-Task | Reference File | Load Condition |
| :--- | :--- | :--- |
| Grid proportions, type scale, OG safe zones, export specs | [visual-hierarchy.md](./references/visual-hierarchy.md) | Designing any poster, OG card, social banner, or typographic campaign layout |
| Two-step art-direction philosophy & `.png`/`.pdf` craft | [canvas-design.md](./references/canvas-design.md) | Creating original art-directed posters, visual philosophies, or `.png`/`.pdf` graphics |
| Curated hex palettes & font pairings | [theme-palettes.md](./references/theme-palettes.md) | Choosing ready-made color/font themes for posters, decks, or campaign cards |

## Execution Workflow

1. **Define canvas & context:** Lock dimensions, safe margins, viewing distance (feed thumbnail vs. full-screen poster), and brand palette/fonts.
2. **Load visual hierarchy reference:** Read `visual-hierarchy.md` to apply exact canvas presets, scale ratios, and contrast rules.
3. **Compose structure first:** Place background, focal element, primary headline, and metadata/CTA on an explicit grid before adding texture or accent graphics.
4. **Audit at 25% zoom:** Downscale preview to thumbnail size to verify contrast, hierarchy, and zero edge clipping before exporting.
