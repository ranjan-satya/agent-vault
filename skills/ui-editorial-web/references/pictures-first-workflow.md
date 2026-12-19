# Pictures First, Then Code Workflow

High-leverage workflow for visually demanding landing pages (distilled from DesignCode's *Pictures First, Then Code* & `MengTo/Skills/image-to-code`).

## 1. Visual Concept Before Code
Do not start visually complex landing pages with blind code generation.
1. **Generate or gather section concepts first:** Use your available `image-generator` subagent (or user-provided inspiration screenshots in `inbox-media/`) to create `16:9` section concepts one section at a time (hero first, then features, pricing, footer).
2. **Pick one winner before coding:** Generating and discarding cheap visual concepts beats building and refactoring multiple full coded sections.
3. **Analyze before implementing:** Extract the winning image's exact spatial proportions, focal anchor, grid rails, typography scale, palette, and negative space—then build faithfully instead of drifting back to generic SaaS defaults. Use reference screenshots **for layout & rhythm inspiration only**: keep original content/branding, and verify commercial font licenses (mapping proprietary brand fonts to free Google Fonts or Fontshare equivalents unless licensed).

## 2. Lock the Visual Recipe (`design.md`)
Once the hero and first section feel right, lock the tokens in a short project `design.md` so every later section stays cohesive:
- **Typography ("Tight big, loose small"):** Pick one expressive or clean family (avoid generic Inter defaults when editorial character helps) + monospace labels. Example: weight `400` display headings with `-0.025em` tracking + uppercase monospace metadata (`>= 11px`, `0.00em–0.05em`).
- **4-Color Discipline:** `1` background (near-black or warm paper), `1` primary ink, `1` subtle detail accent (borders/markers), and `1` distinct action accent (primary buttons/CTAs).
- **Clean SVG Logos:** Avoid rough code-drawn LLM logos—generate clean mark concepts as raster PNGs first, then trace/simplify into a crisp `< 3 KB` SVG.

## 3. Single-Layer Surgical Iteration
- **One note at a time:** Refine finished layouts with short, targeted single-layer fixes (e.g., border sharpness -> hover glint -> light-mode subtle borders) rather than giant re-prompting.
- **Avoid nested box clutter:** Never stack cards-inside-cards-inside-cards or pepper the first screen with fake pills and KPI badges.
- **Targeted edits on large files:** Search for the exact target section before editing instead of loading huge single-file HTML pages whole.
- **Independent visual check:** Hand screenshots/code to `@design-critic` with explicit pass/fail gates rather than self-grading.
