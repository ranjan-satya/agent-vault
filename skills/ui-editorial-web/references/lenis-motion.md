# Lenis & Motion Integration Blueprint

Use smooth scroll and micro-interactions to give editorial pages tactile weight without hijacking user control.

## 1. Non-Negotiable Guardrails
- **No scroll-jacking:** Never lock the viewport, snap-trap sections, or override native scrollbar speed to extreme values.
- **No 3D scroll gimmicks:** Ban scroll-linked 3D card flips, continuous WebGL scroll shaders, and multi-layer parallax that induces motion sickness.
- **Reduced motion is a hard off-switch:** When `prefers-reduced-motion: reduce` is active, **do not** initialize Lenis and wrap the app in `<MotionConfig reducedMotion="user">`.
- **Nested scroll safety:** Mark scrollable drawers/modals/code blocks with `data-lenis-prevent` so Lenis does not swallow inner scrolling.

## 2. Clean Lenis + React Lifecycle

```tsx
"use client";
import { useEffect, useRef } from "react";
import Lenis from "lenis";
import { MotionConfig } from "motion/react";

export function SmoothScrollProvider({ children }: { children: React.ReactNode }) {
  const lenisRef = useRef<Lenis | null>(null);

  useEffect(() => {
    const prefersReduced = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    if (prefersReduced) return;

    const lenis = new Lenis({
      duration: 1.05,
      easing: (t) => 1 - Math.pow(1 - t, 3), // cubic ease-out, responsive feel
      smoothWheel: true,
      touchMultiplier: 1.0,
    });
    lenisRef.current = lenis;

    let rafId = 0;
    const raf = (time: number) => {
      lenis.raf(time);
      rafId = requestAnimationFrame(raf);
    };
    rafId = requestAnimationFrame(raf);

    return () => {
      cancelAnimationFrame(rafId);
      lenis.destroy();
      lenisRef.current = null;
    };
  }, []);

  return <MotionConfig reducedMotion="user">{children}</MotionConfig>;
}
```

## 3. Motion Choreography Defaults
- **Editorial reveal curve:** `[0.22, 1, 0.36, 1]` (quintic/expo-like ease-out), `duration: 0.55–0.75s`.
- **Viewport reveals:** Always set `viewport={{ once: true, amount: 0.2 }}` so content never re-hides on scroll-up.
- **Micro-interactions:** Hover/press scale `0.98–1.02` (`duration: 0.18s`). Never delay click feedback.
- **Anchor links:** Call `lenis.scrollTo(targetId, { offset: -72 })` when a fixed header is present; fall back to native `scrollIntoView` if Lenis is disabled.
