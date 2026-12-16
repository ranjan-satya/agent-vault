---
status: active
vibe: "Modular bento grid, crisp 1px hairline borders, interactive SVG architecture diagrams, technical product landing page"
libraries: ["motion/react", "lucide-react"]
---

# Flavor: Bento SaaS

Use for developer tools, AI/infrastructure product launches, and technical landing pages showcasing concrete capabilities.

## Visual & Typographic System
- **Palette:** High-clarity monochrome surface (`#09090B` obsidian or `#FFFFFF` crisp light), subtle elevated cell fill (`+3%` lightness/darkness), `1px` crisp borders (`rgba(255,255,255,0.09)` / `rgba(0,0,0,0.08)`), single sharp functional accent.
- **Typography:** Crisp geometric sans (`Geist`, `Inter`, `Satoshi`) with tight display tracking (`-0.03em`) + monospace (`JetBrains Mono` / `Geist Mono`) for specs, latencies, code snippets, and eyebrow labels.
- **Grid:** Strict modular bento layout (`gap-3` or `gap-4`, uniform `12px–16px` cell radius) where each cell demonstrates **one** real capability via an interactive SVG schematic, terminal snippet, or live micro-widget.

## Interaction & Motion Signature
- **Interactive Diagrams:** Prefer inline interactive SVGs (`interactive-svg.md`) with clickable/hoverable nodes over static marketing illustrations.
- **Micro-Interactions:** Instant tactile hover border highlights (`150ms`), clean tab/toggle state transitions (`layoutId` shared highlight), zero heavy page-wide scroll choreography.
- **Restraint:** Keep bento grids to `4–6` high-signal tiles; every tile needs a real interactive detail or technical proof—no filler text boxes.
