# Editorial Web — Anti-Slop Baseline

Universal hygiene checklist for every `ui-editorial-web` project regardless of chosen flavor (includes distilled craft checks from `jakubkrehel/skills`, `emilkowalski/skills`, and `tastemaker`).

## 1. Typography & Hierarchy
- **Font discipline:** Maximum 2 font families (e.g., 1 display/serif + 1 crisp sans, or 1 sans + 1 monospace).
- **Unitless line-height & tracking:** Display `1.1`, headings `1.2–1.3` (`-0.01em` to `-0.02em` at `>= 24px`), body `1.5–1.6` (`55ch–70ch` measure). Below `18px`, keep weight `>= 400`.
- **Smart wrapping & numbers:** `text-wrap: balance` on headings/short blurbs (never paragraphs); `text-wrap: pretty` on paragraphs; `font-variant-numeric: tabular-nums` on timers, counters, and prices.
- **Mobile input & root smoothing:** Keep inputs `>= 16px` on mobile to prevent iOS zoom; apply font smoothing once at root (`antialiased`).

## 2. Surfaces, Geometry & Layout Resilience
- **Concentric border radius:** For nested inset surfaces (`<= 24px` padding), set `outerRadius = innerRadius + padding + borderWidth`.
- **Optical alignment & SVG hygiene:** Nudge icon-side button padding `-2px`; outline content images with `1px` inset `oklch(0 0 0 / 0.1)` (light) / `oklch(1 0 0 / 0.1)` (dark); use `currentColor` on UI icons.
- **Flex/Grid overflow guards:** Add `min-width: 0` on text-holding flex children, `minmax(0, 1fr)` on grid tracks, `flex-shrink: 0` on icons/avatars, and `scroll-padding-block-start` on scrollers with sticky headers.
- **Touch & hover safety:** Scope hover-only effects to `@media (hover: hover)`; keep interactive hit targets `>= 24x24px` (`40–44px` via pseudo-element when visually smaller); add `overscroll-behavior: contain` on scrollable overlays.
- **Zero Layout Shift (CLS = 0):** Reserve explicit dimensions (`aspect-*` / `width`+`height`) on media and reserve space for dynamic labels/banners so buttons never jump.

## 3. Contrast & Semantic Color Contract
- **Pairwise contrast check:** Verify *every rendered pairing* (badges, hover fills, borders, disabled states, overlays)—not just body text: `>= 4.5:1` text, `>= 3:1` large text (`>= 24px` / `18.67px` bold) and UI boundaries. On failure, adjust lightness (`L` in OKLCH) within the hue family or fall back to safe neutral.
- **Semantic token discipline:** Reference role tokens (`--color-text-secondary`), keep status hues `>= 15°` away from brand accent, and prefer `in oklab` / `in oklch` for multi-hue gradients.
- **Progressive enhancement & landmarks:** Semantic `<header>`, `<main>`, `<nav>`, `<section>`, visible `:focus-visible` rings, and full readability with `prefers-reduced-motion: reduce`.

## 4. Banned Editorial Slop (Must Be Zero)
- [ ] Zero scroll-jacking traps, forced section snapping, or locked scrollbars.
- [ ] Zero gratuitous Three.js/WebGL particle fields or 3D scroll-linked gimmicks.
- [ ] Zero generic purple/cyan neon mesh gradients behind every card.
- [ ] Zero fake testimonial avatars, fake "Featured in" logo strips, or fabricated social proof.
- [ ] Zero `scale(0)` entrances, `ease-in` UI reveals, `transition: all`, or animating layout properties (`width`, `height`, `top`, `left`, `margin`).
