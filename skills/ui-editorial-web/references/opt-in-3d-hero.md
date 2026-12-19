# Opt-In 3D Hero & Perspective Depth

**Activation Gate:** Load this reference **ONLY after** presenting 2D options first and receiving explicit user confirmation to opt into 3D depth or WebGL. Never load for `ui-utilitarian-app` or unrequested 2D pages.

---

## Tier 1 — Lightweight CSS 3D Cursor Tilt (Zero WebGL)

Best for product mockups, hero dashboard frames, or layered editorial cards needing subtle physical depth (`Dg5ThLByVmU` pattern):

- **Bounded tilt:** Keep rotation subtle (`<= 3–5 deg` on `rotateX` / `rotateY`) inside `perspective: 1000px`. Never warp readable body text or buttons.
- **Pointer & accessibility guards:** Apply cursor tracking only inside `@media (hover: hover) and (pointer: fine)` and disable rotation completely under `prefers-reduced-motion: reduce`.
- **Single-RAF ref writes:** Update `--rx` / `--ry` CSS custom properties via `requestAnimationFrame` on `ref.current.style` (never React `useState` per `mousemove`), and reset cleanly on `mouseleave`.

```css
.tilt-stage { perspective: 1000px; }
.tilt-card {
  transform: rotateX(var(--rx, 0deg)) rotateY(var(--ry, 0deg));
  transition: transform 220ms cubic-bezier(0.23, 1, 0.32, 1);
}
@media (hover: none), (prefers-reduced-motion: reduce) {
  .tilt-card { transform: none !important; }
}
```

---

## Tier 2 — Procedural WebGL / Three.js Showcase (Heavy Opt-In)

Use only when the user explicitly approves a 3D hero centerpiece (e.g., interactive product object, procedural terrain, or particle dissolve):

- **Strict performance & size cap:** Target `60fps` (`24fps` hard floor) and keep total self-contained 3D page/bundle assets lean (`< 7–10 MB` max).
- **Pause off-screen & reduced motion:** Pause the WebGL `requestAnimationFrame` loop via `IntersectionObserver` when scrolled past the hero, and render a crisp static fallback image/canvas when `prefers-reduced-motion: reduce` is active.
- **Vetted external pattern references & gated hero concepts** *(for interactive WebGL / depth builds)*:
  - [`hover-particle-dissolve`](https://github.com/MengTo/Skills/tree/main/agent-skills/3d/hover-particle-dissolve) — Surface-sampled particles with spring return (covers cursor **Particle Portrait** point clouds and **Dither Burst** transitions)
  - [`interactive-topography`](https://github.com/MengTo/Skills/tree/main/agent-skills/3d/interactive-topography) — Pointer-elevated contour terrain
  - [`3d-feature-objects`](https://github.com/MengTo/Skills/tree/main/agent-skills/3d/3d-feature-objects) — Procedural Three.js hero objects
  - **Exploded Product Layer View** *(Reel #11 `Dgq1SwyiTUR`)* — Isometric/3D hardware stack breaking apart into labeled callout layers (prefer interactive layer toggle or bounded transform offset without scroll-jacking)
