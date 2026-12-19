# Agent Vault Inbox

Drop raw links, notes, screenshots (`inbox-media/`), GitHub skill repos, or 21st.dev component snippets here.
When ready, open **any** AI agent (Antigravity, Claude Code, OpenCode, Codex, Cursor) and say: **"Triage my inbox"** (triggers `vault-manager`).

## Triage Queue

<!-- Add new items under Pending using the lightweight format below. -->

### Pending

- **[Example — delete or replace]**
  - **Source:** `<YouTube / Instagram Reel / GitHub / 21st.dev URL>`
  - **Media:** `inbox-media/<optional-screenshot.png>`
  - **Note:** `<1-2 lines on what to extract: motion feel, layout pattern, component, or workflow>`
  - **Kind (optional):** `hygiene` *(merge into anti-slop-baseline.md)* | `flavor` *(new flavor-<slug>.md)* | `component` | `skill`
  - **Target Domain (optional):** `ui-editorial-web` | `ui-utilitarian-app` | `media-video-motion` | `brand-marketing-assets`

---

### Processed Archive

<!-- vault-manager moves triaged entries here with date, classification (Rule A), and destination path. -->

- **[2026-12-16] Saptarshi Prakash — *The ONLY Claude Skills You'll EVER Need*** (`https://www.youtube.com/watch?v=H0358CPqRHU`)
  - **#1 `emilkowalski/skills` (Merged partial):** Easing curves, frequency matrix, springs, and perf/CLS rules → `skills/ui-editorial-web/references/motion-craft.md` + `agents/design-critic.md`.
  - **#2 `codeswithroh/tastemaker` (Merged partial, Rule A):** Continuous pairwise contrast contract → `ui-editorial-web` & `ui-utilitarian-app` `references/anti-slop-baseline.md`; skipped 66 KB raw skill.
  - **#3 `anthropics/skills/canvas-design` (Added):** Two-step art-direction workflow → `skills/brand-marketing-assets/references/canvas-design.md`.
  - **#4 `anthropics/skills/theme-factory` (Merged partial):** 10 curated hex/font palettes → `skills/brand-marketing-assets/references/theme-palettes.md`.
  - **#5 `anthropics/skills/frontend-design` (Skipped):** Redundant with `ui-editorial-web` + `ui-utilitarian-app` baseline & One-Flavor Isolation.
  - **#6 `ui.shadcn.com/docs/skills` (Merged partial):** Added `components.json` awareness note → `skills/mcp-ops/SKILL.md`.
  - **#7 `jakubkrehel/skills` (Merged partial, Rule A):** Concentric radii, optical alignment, OKLCH token/contrast rules, `min-width: 0` / `flex-shrink: 0`, and hit-area/a11y rules → both `anti-slop-baseline.md` files + `agents/design-critic.md`.
  - **#8 `Owl-Listener/designer-skills` (Skipped):** Heavy UX-research/process bundle (91 skills) outside solo-builder workflow.

- **[2026-12-17] DesignCode (Meng To) — *How I Design Landing Pages With AI Now: Pictures First, Then Code*** (`https://www.youtube.com/watch?v=towDbPfhJ64`)
  - **Pictures-First Workflow (`image-to-code` distilled):** Section-first visual concepts, `design.md` lock ("tight big, loose small" + 4-color discipline), `< 3 KB` traced SVG logos, and surgical single-layer iteration → `skills/ui-editorial-web/references/pictures-first-workflow.md`.
  - **`image-first-grid-layout` (Added as Flavor):** Full-bleed stage + directional scrims + quiet structural rails → `skills/ui-editorial-web/references/flavor-image-first-grid.md` (registered in `ui-editorial-web/SKILL.md`).
  - **`gradient-border-flashlight` (Added Snippet):** Pointer-driven `1px` `mask-composite` rim glow across card gutters → `skills/ui-editorial-web/references/curated-components.md`.
  - **`workflow-score-to-target` & word-reveal cadence (Merged partial):** Blind `/10` rubric scoring + `40–90ms` word-by-word reveal / single hero moment → `agents/design-critic.md` + `skills/ui-editorial-web/references/motion-craft.md`.
  - **Skipped:** `MengTo/Skills` 301-skill raw dump, Three.js 3D shader skills (`ui-editorial-web` bans WebGL bloat), `browser-video-recording`, and paid Mobbin/Higgsfield MCPs.

- **[2026-12-19] Charles Liu (`@charles.unemployed`) — *17 Design Polish Tips* + `userinterface.wiki` & `interfacecraft.dev`** (`https://www.instagram.com/reel/Dg2mDu4Rx75/`)
  - **Stored Inspiration & Pattern Catalog (Option A):** `userinterface.wiki` (free/open, 37 demos), `interfacecraft.dev` (paid/waitlist Jan 2027), plus named interaction patterns (`ResizeObserver` bounds, blur-to-sharp `[0.19, 1, 0.22, 1]`, fanned card deck, highlight stick-out rows) → `skills/ui-editorial-web/references/design-references.md` (and wired persistent option-grounding rules into `AGENTS.md`, `CLAUDE.md`, and UI `SKILL.md`s).
  - **Component Interaction Defaults vs. Flavors:** Added universal **Standard Component Interaction Defaults** table (`motion-craft.md`) + `24fps+` floor & `isolation: isolate` group fades.
  - **Polish Rules Merged (Rule A):** Hue-tinted neutral grays, `slashed-zero` on codes, `100svh` static mobile heroes, eased scrims, 3-layer hue-tinted shadows, `hanging-punctuation`, `align-items: baseline`, `Delete` separation, sentence-case verb CTAs, and `>= 1.7×` hero CTA → both `anti-slop-baseline.md` files, `layout-density.md`, and `agents/design-critic.md`.
  - **Skipped:** Raw `LemonFace0309/charles-skills` 29-skill bundle (prevented duplicate triggers).

- **[2026-12-19] Leo Hartman (`@leohartman.ai`) — *20 Signs a Design Is AI Slop*** (`https://www.instagram.com/reel/Dg8UxolI1A-/`)
  - **Merged AI-Slop Tells (Rule A):** Added 15 new layout/chrome/copy tells (arrows on every button, interpuncts, eyebrow+pill stacking, forced single italic word, 3-icon-card rows, colored left borders, sourceless hero glows, `Instrument Serif` + `#F4F1EA` cliché pile-up, dithering, two-word fragment/buzzword copy) → `ui-editorial-web` & `ui-utilitarian-app` `references/anti-slop-baseline.md` + `agents/design-critic.md`.

- **[2026-12-19] Shiv (`@shiv.remastered`) — *13 Microinteractions (Part 1)*** (`https://www.instagram.com/reel/DgsEoveSQFd/`)
  - **Merged Component Defaults (Rule A / Universal Component Strategy):** Added Tab Switcher (`position + width` `layoutId`), Number Counter (`tabular-nums`), Icon Morph (`±45°` / `scale + blur`), Expanding Buttons (`hover + :focus-visible`), Directional Step Slides, Animated Sorting / Drag Displacement / Undo, and Editorial-only Magnetic CTAs (`<= 10px` desktop-only) → `skills/ui-editorial-web/references/motion-craft.md`.

- **[2026-12-19] Charles Liu (`@charles.unemployed`) — *10 Underrated Tips to Unslop Your Website*** (`https://www.instagram.com/reel/Dg5ThLByVmU/`)
  - **Merged Polish Rules (Rule A):** Strip redundant hairline borders (group with whitespace first) + subtle `2–4%` grain on sterile gradients → both `anti-slop-baseline.md` files + `agents/design-critic.md`.
  - **2D-First + Opt-In 3D Gate:** Created `skills/ui-editorial-web/references/opt-in-3d-hero.md` (Tier 1 CSS `3–5°` cursor tilt visually verified in Reel frames + Tier 2 opt-in WebGL/Saltmere patterns) and wired the 2D-First / Opt-In 3D Gate into `AGENTS.md`, `CLAUDE.md`, and `ui-editorial-web/SKILL.md`.
  - **Visual Frame Inspection:** Added `--frames-at` / `--frames-dir` 1s frame-pair extraction to `extract_video_intel.py` and `vault-manager/SKILL.md`.

- **[2026-12-19] David Feldman (`theecommguy`) — *10 High-Craft Transitions AI Won't Do Unless You Ask*** (`https://www.instagram.com/reel/Dg_YniKNg2k/`)
  - **Added & Upgraded Shared Component Defaults (`Scope: App + Editorial`):** Filled **Toggle squash** placeholder, upgraded **Tab pill glide** (leading-edge-first glide), and added **Hold to confirm** (drain-back on early release), **Skeleton handoff** (no hard swap, CLS = 0), **Button to progress** (pill-to-bar `tabular-nums` morph), and **Search expand** (icon unrolls to field) → `skills/ui-editorial-web/references/motion-craft.md`.
  - **Upgraded & Added Editorial-Only Defaults (`Scope: Editorial / Consumer only`):** Upgraded **Magnetic CTAs** (2-layer label differential) and added **Velocity tilt** (drag-speed slider bubble) + **Liquid heart** (sloshing fill) → `skills/ui-editorial-web/references/motion-craft.md`.
  - **Cross-Domain App Wiring:** Linked `App + Editorial` defaults from `skills/ui-utilitarian-app/SKILL.md`, synced `AGENTS.md`, `CLAUDE.md`, and `agents/design-critic.md` so functional tactile defaults apply automatically in both app and editorial builds.
  - **Skipped Duplicate:** Origin-aware menu (`transform-origin` + `scale(0.95)`) already present in `motion-craft.md` (retained as **Popovers / Origin-Aware Menus**).

- **[2026-12-19] Charles Liu (`@charles.unemployed`) — *10 Niche Animation Hacks (In under 50 seconds)*** (`https://www.instagram.com/reel/Df2jIVJxcTM/`)
  - **Added 4 Net-New Defaults (`motion-craft.md` Section 6):** **Error Input Shake** (`translateX` `360ms`), **CSS Accordions `interpolate-size: allow-keywords`**, and **Instant Theme Switch** (`.theme-switching * { transition: none !important }`) as `App + Editorial`; **Carousel / Drag Rubber-Banding** (`over / (over + 150)`) as `Editorial / Consumer only`.
  - **Skipped 6 Duplicates:** Scale from `0.97` (`0.95`), press `scale(0.97)`, directional stepper slides, `transform` over `left`/`top`, tooltip instant adjacent hover, and velocity springs were already present in `motion-craft.md`.

- **[2026-12-19] Shiv (`@shiv.remastered`) — *11 More Microinteractions (Part 2)*** (`https://www.instagram.com/reel/Dgz3A-WSu2P/`)
  - **Added & Upgraded (`App + Editorial` in `motion-craft.md` Section 6):** Connected step progress track, live input requirement validation, swipe-to-action list reveal, selection-bounds floating toolbar, multi-selection drag card stack, last-item-to-empty-state collapse/rise handoff (`200ms -> 220ms`), plus optional toggle-origin `startViewTransition` circular theme reveal alongside instant fallback.
  - **Added (`Editorial / Consumer only`):** Subtle `360ms` particle completion burst (excluded from routine SaaS checkboxes) and broadened overdrag rubber-banding note to bounded custom lists.
  - **Skipped Duplicates:** Skeleton handoff and Hold-to-confirm (`600ms–1.2s`) were already present from Reel #5.

- **[2026-12-19] David Feldman (`theecommguy`) — *10 Design Tips for Better UI/UX*** (`https://www.instagram.com/reel/DgJO_e6tVkF/`)
  - **Added Partial Rules (`motion-craft.md` Sections 2 & 5):** Asymmetric exits (`~30%` shorter than entrances) across `App + Editorial`, plus strictly guarded `Editorial / Consumer only` expressiveness (capped `30–50ms` list stagger, subtle anticipation wind-up, `30–60ms` follow-through settle, and curved X/Y arc paths for add-to-cart/fly-to-target).
  - **Skipped 6 Duplicates:** `150–250ms` dropdowns, `scale(0.95)` popovers, toggle squash & stretch, `--ease-in-out` moves, zero bounce on everyday dialogs, and banned utilitarian list staggers were already covered.

- **[2026-12-19] `digitflo` — *8 AI Design Reference Sites (Hindi)*** (`https://www.instagram.com/reel/Dg1ZUi2Ic_4/`)
  - **Added 6 Free Galleries (`design-references.md` Section 1):** `landdding.com`, `recent.design`, `footer.design`, `60fps.design`, `iconly.design`, and `fontinlogo.com` (free brand font lookup only -> map to open-source Google Fonts / Fontshare).
  - **Added Guardrail (`pictures-first-workflow.md`):** Explicit reminder to use screenshot references for layout/rhythm only (never copy branding) and check commercial font licenses before shipping.
  - **Skipped Paid Resources:** Excluded `motionin.design` (paid prompt unlocks) and `backgrounds.supply` (paid pack) per zero-spend preference.

- **[2026-12-19] David Feldman (`theecommguy`) — *10 UX/UI Tips That Make Websites Easier to Use*** (`https://www.instagram.com/reel/DgWIRkYtR2T/`)
  - **Merged Hygiene Rules (Rule A):** Consistent primary CTA anchor across steps (`Step X of Y`), actionable error fix copy, scroll-position restoration on back navigation, disabled-button reason hints, explicit checkmark + border selected cards, and `55ch–70ch` prose measure in utilitarian → `ui-utilitarian-app/references/layout-density.md` + both `anti-slop-baseline.md` files.
  - **Skipped 5 Duplicates:** Labels above inputs, step progress tracking, destructive `Delete` separation, teaching empty states, and editorial `55ch–70ch` measure were already present.

- **[2026-12-19] David Feldman (`theecommguy`) — *10 Niche Website Effects*** (`https://www.instagram.com/reel/Dgq1SwyiTUR/`)
  - **Added 2D Signature Hero Anchors (`design-references.md` Section 2):** Before / After Split Hero (`clip-path`), Cursor Spotlight / X-Ray Reveal, and Split-Flap Departure Headline.
  - **Added Gated 3D/Particle Options (`opt-in-3d-hero.md` Tier 2):** Exploded Product Layer View + Particle Portrait / Dither Burst variants on `hover-particle-dissolve` (loaded only after explicit 3D opt-in).
  - **Skipped Gimmicks:** Liquid page-distortion ripples, magnetic repelling body/hero text, and gravity-falling H1 letters (degrade legibility/scannability).

- **[2026-12-19] Charles Liu (`@charles.unemployed`) — *20 Tips to Unslop AI Designs*** (`https://www.instagram.com/share/GADgkoOuC`)
  - **Merged 4 Rule A Refinements:** Single icon family & consistent stroke weight + optical centering (`align by eye`), monospace restricted to IDs/code/metrics in editorial, drop redundant filler labels, and anchor SaaS heroes in specific outcomes/real UI over abstract slogans → both `anti-slop-baseline.md` files + `agents/design-critic.md`.
  - **Skipped 16 Duplicates:** Filler badges, random italic headline words, spacing before borders, concentric radii, WCAG contrast, `text-wrap`, `tabular-nums`, loading states, single CTA emphasis, and tactile motion were already enforced.
