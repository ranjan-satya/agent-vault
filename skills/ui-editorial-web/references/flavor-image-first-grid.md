---
status: active
vibe: "Full-bleed photographic or cinematic media stage, directional dark scrims, quiet structural guide rails, edge-anchored editorial blocks"
libraries: ["motion/react"]
---

# Flavor: Image-First Grid

Use for high-craft product showcases, studio/observatory landing pages, and brand narratives led by a dominant full-bleed photographic or atmospheric scene.

## Visual & Spatial System
- **Image as the Stage:** Let a single full-bleed landscape or atmospheric visual fill the viewport (`100dvh`), layered with directional dark gradient scrims (left-to-right + bottom-up vignettes) so copy stays high-contrast (`>= 4.5:1`) without washing out the scene.
- **Visible Quiet Scaffolding:** Impose product-grade structure with `1px` outer container rails, subtle vertical column guides, and small corner/crosshair markers (`rgba(255,255,255,0.08)`).
- **Anchored Asymmetry:** Anchor the hero headline and single primary CTA low or along a deliberate leading edge so the visual focal point breathes—never crowd the center with stacked SaaS cards.
- **Translucent Chrome:** Supporting cards and top navigation use low-fill translucent dark surfaces (`1px` subtle borders, zero muddy opaque boxes) so they sit cleanly on the stage.

## Typography & Palette
- **Tight Big, Loose Small:** Clean display sans (`Geist`, `Plus Jakarta Sans`) at `-0.025em` tracking paired with quiet uppercase monospace micro-labels (`>= 11px`).
- **Restrained Palette:** Neutral dark/smoke canvas derived from the scene + one quiet detail tint + one separate button accent.

## Avoid
- Turning the hero photo into a cramped background behind a generic centered SaaS grid.
- Stacking cards inside cards or filling more than `35%` of the initial viewport with UI chrome.
- Heavy multi-color accents or WebGL/3D bloat unless explicitly requested.
