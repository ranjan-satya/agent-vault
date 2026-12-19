# Editorial Web — Anti-Slop Baseline

Universal hygiene checklist for every `ui-editorial-web` project regardless of chosen flavor (includes distilled craft checks from `jakubkrehel/skills`, `emilkowalski/skills`, and `tastemaker`).

## 1. Typography & Hierarchy
- **Font discipline:** Maximum 2 font families (e.g., 1 display/serif + 1 crisp sans, or 1 sans + 1 monospace).
- **Unitless line-height & tracking:** Display `1.1`, headings `1.2–1.3` (`-0.01em` to `-0.02em` at `>= 24px`), body `1.5–1.6` (`55ch–70ch` measure). Below `18px`, keep weight `>= 400` (thin strokes vanish at small sizes).
- **Smart wrapping, alignment & numbers:** `text-wrap: balance` on headings/short blurbs (never paragraphs); `text-wrap: pretty` on paragraphs; left-align any text past 2 lines; `align-items: baseline` when mixing font sizes on one row (`$24 /mo`); `hanging-punctuation: first` on pull quotes; `tabular-nums` on timers/counters/prices and `slashed-zero` on codes/keys.
- **Buttons, CTAs, forms & mobile inputs:** Keep button labels single-line (`whitespace-nowrap`, verb-first sentence case), `2:1` side-to-top padding, hero primary CTA `>= 1.7×` secondary button size, and anchor the primary CTA consistently across multi-step flows (`Step X of Y`). Keep inputs `>= 16px` on mobile, place labels above inputs, explain why when a button is disabled, and write actionable error fixes (*"Enter a valid email"*); apply font smoothing once at root (`antialiased`).

## 2. Surfaces, Geometry & Layout Resilience
- **Concentric border radius & shadows:** For nested inset surfaces (`<= 24px` padding), set `outerRadius = innerRadius + padding + borderWidth`. Stack 3 subtle shadow layers (`1px` ring + contact + soft lift) and tint shadows toward the hue on colored surfaces—never drop muddy gray shadows onto saturated backgrounds.
- **Optical alignment & SVG hygiene:** Nudge icon-side button padding `-2px`; give hover/active row highlights negative inline margin equal to inline padding so text aligns on one straight edge; outline content images with `1px` inset `oklch(0 0 0 / 0.1)` (light) / `oklch(1 0 0 / 0.1)` (dark); use `currentColor` on UI icons.
- **Eased scrims, grain & viewport stability:** Use multi-stop eased gradients / `mask-image` smoothstep stops instead of linear `0% -> 100%` fades that leave a hard line; add lightweight `2–4%` SVG/CSS grain texture when large gradients feel flat or sterile; use `100svh` for static mobile hero stages so address-bar collapse never shifts content.
- **Flex/Grid overflow & border restraint:** Don't box every container in unnecessary `1px` hairline borders—group with whitespace first and keep borders only where structure needs them. Add `min-width: 0` on text-holding flex children, `minmax(0, 1fr)` on grid tracks, `flex-shrink: 0` on icons/avatars, `scroll-padding-block-start` on sticky-header scrollers, and `isolation: isolate` on stacked elements fading as one group.
- **Touch, hover, scroll & metadata:** Scope hover-only effects to `@media (hover: hover)`; keep interactive hit targets `>= 24x24px` (`40–44px` via pseudo-element when visually smaller); add `overscroll-behavior: contain` on scrollable overlays; preserve scroll position on back navigation to long lists/grids; include proper `<title>`, meta description, and OpenGraph preview tags before shipping.
- **Zero Layout Shift (CLS = 0):** Reserve explicit dimensions (`aspect-*` / `width`+`height`) on media and reserve space for dynamic labels/banners so buttons never jump.

## 3. Contrast & Semantic Color Contract
- **Hue-consistent neutral scale & pairwise contrast:** Tint neutral grays toward one consistent hue (never pure flat `#d1d1d1` or mixed warm+cool grays). Verify *every rendered pairing* (badges, hover fills, borders, disabled states, overlays)—`>= 4.5:1` text, `>= 3:1` large text (`>= 24px` / `18.67px` bold) and UI boundaries. On colored fills, use white or a dark shade from that fill's own scale—never pure black. On failure, adjust OKLCH lightness (`L`) or fall back to safe neutral.
- **Semantic token discipline & selected cues:** Reference role tokens (`--color-text-secondary`), keep status hues `>= 15°` away from brand accent, mark selected option cards with checkmarks + borders (never color alone), and prefer `in oklab` / `in oklch` for multi-hue gradients.
- **Progressive enhancement & landmarks:** Semantic `<header>`, `<main>`, `<nav>`, `<section>`, visible `:focus-visible` rings, and full readability with `prefers-reduced-motion: reduce`.

## 4. Banned Editorial Slop (Must Be Zero Pile-Up)
- [ ] Zero scroll-jacking traps, forced section snapping, or locked scrollbars.
- [ ] Zero unapproved WebGL particle fields or 3D gimmicks (only use 3D after explicit user opt-in via `opt-in-3d-hero.md`).
- [ ] Zero generic purple/cyan neon mesh gradients behind every card or unmotivated dithering overlays.
- [ ] Zero fake testimonial avatars, fake "Featured in" logo strips, fabricated stats (`99.99%`, `12B+`), or pulsing fake-live status dots.
- [ ] Zero AI template pile-ups: boxing every element in redundant hairline borders, pills + eyebrows stacked above every headline, one forced italic word per headline, arrows (`→`) on every button, interpuncts (`·`) between words, wrapping everything in cards, 3-icon-cards-in-a-row clichés, colored left-border callouts, numbered `01/02/03` steps everywhere, `Instrument Serif` + `#F4F1EA` cream clichés, or copy clichés (*"One X. Every Y."*, `"quiet"`, `"real"`, `"discerning"`).
- [ ] Zero `scale(0)` entrances, `ease-in` UI reveals, `transition: all`, repeated scroll fade-ins on every section, or animating layout properties (`width`, `height`, `top`, `left`, `margin`).
