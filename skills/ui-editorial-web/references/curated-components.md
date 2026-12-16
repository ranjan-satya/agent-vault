# Curated Editorial Components

Structured catalog for reusable 21st.dev, YouTube, and Instagram Reel UI components curated for `ui-editorial-web`.

## Storage Rules
1. Keep entries concise: store **what makes it work**, dependencies, and clean minimal TSX/CSS—never paste entire design-system boilerplate.
2. Only store components that respect `ui-editorial-web` constraints (no scroll-jacking, no WebGL bloat, `prefers-reduced-motion` safe).
3. Tag each component with clear `Category` and `Dependencies` so future lookups are fast.

---

## Entry Template

```markdown
### <Component Name>
- **Category:** `<Hero | Bento | Navigation | Card | Diagram | Typography | Footer>`
- **Source:** `<21st.dev / Reel / YouTube URL>`
- **Media Ref:** `<inbox-media/filename.png or N/A>`
- **Dependencies:** `<e.g. motion/react, lucide-react, Tailwind v4>`
- **Why It Works:** `<1-2 sentences on spacing, motion curve, or interaction detail>`
- **Customization Notes:** `<Tokens, props, or reduced-motion adjustments>`

\`\`\`tsx
// Minimal, production-ready snippet
\`\`\`
```

---

## Saved Components

<!-- Add curated entries below using the Entry Template above. -->
