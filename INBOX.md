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
