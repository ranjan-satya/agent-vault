# Editorial Web — Anti-Slop Baseline

Universal hygiene checklist for every `ui-editorial-web` project regardless of chosen flavor.

## 1. Typography & Readability
- **Font discipline:** Maximum 2 font families (e.g., 1 expressive display/serif + 1 crisp sans, or 1 sans + 1 monospace). Never mix 3+ display fonts.
- **Editorial measure:** Constrain long-form body copy to `55ch–70ch` with `1.55–1.75` line height.
- **Scale & hierarchy:** Hero display scales cleanly (`clamp()`) without wrapping awkward single-word orphans on `375px` mobile.

## 2. Layout, Performance & Accessibility
- **Zero Layout Shift (CLS = 0):** Reserve explicit aspect ratios (`aspect-[16/10]`, `width`/`height`) on every image, SVG, and media container.
- **WCAG AA contrast:** Body copy >= `4.5:1`, headlines/muted captions >= `3:1` (never unreadable `opacity-30` gray text on textured backgrounds).
- **Semantic landmarks:** Proper `<header>`, `<main>`, `<nav>`, `<section>`, `<article>`, and visible `:focus-visible` outlines.
- **Progressive enhancement:** Page content must be readable and navigable even if JS animations are disabled or `prefers-reduced-motion: reduce` is active.

## 3. Banned Editorial Slop (Must Be Zero)
- [ ] Zero scroll-jacking traps, forced section snapping, or locked scrollbars.
- [ ] Zero gratuitous Three.js/WebGL particle fields or 3D scroll-linked gimmicks.
- [ ] Zero generic purple/cyan neon mesh gradients behind every card.
- [ ] Zero fake testimonial avatars, fake "Featured in" logo strips, or fabricated social proof.
- [ ] Zero animating layout properties (`width`, `height`, `top`, `left`, `margin`).
