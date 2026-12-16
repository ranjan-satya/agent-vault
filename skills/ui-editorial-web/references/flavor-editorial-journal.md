---
status: active
vibe: "Serif-led editorial essay & portfolio, warm paper/ink palette, generous whitespace, calm scroll cadence"
libraries: ["lenis", "motion/react"]
---

# Flavor: Editorial Journal

Use for personal portfolios, founder letters, design/engineering case studies, and narrative product essays.

## Visual & Typographic System
- **Palette:** Warm paper surface (`#FAF9F6` / `#111110` dark inverse), deep ink text (`#141413`), muted stone secondary (`#5C5A54`), hairline dividers (`rgba(20,20,19,0.12)`), and one restrained editorial accent (e.g., terracotta, forest, or cobalt).
- **Typography:** High-character serif for display headings (`Instrument Serif`, `Newsreader`, or `Playfair Display` with tight `-0.025em` tracking) paired with a clean neo-grotesque body (`Inter`, `Plus Jakarta Sans`, or `Geist`).
- **Grid:** Asymmetric 12-column editorial grid—sticky left margin metadata (`2–3` cols) + generous main reading/case-study column (`7–8` cols), `96px–140px` vertical section breathing room.

## Interaction & Motion Signature
- **Scroll:** Optional subtle Lenis smooth scroll (`duration: 1.05s`) respecting `prefers-reduced-motion`.
- **Reveals:** Calm `opacity: 0 -> 1` + `translateY(16px -> 0)` once on scroll (`[0.22, 1, 0.36, 1]`, `0.6s`).
- **Imagery:** Full-bleed or softly framed (`rounded-none` or `4px` subtle radius) editorial media with caption underneath—never heavy drop shadows or floating cards.
