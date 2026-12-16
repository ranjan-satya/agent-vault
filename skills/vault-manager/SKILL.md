---
name: vault-manager
description: >-
  Maintenance and triage utility for the agent-agnostic agent-vault repository.
  USE ONLY WHEN the user explicitly asks to process/triage INBOX.md, install or
  categorize a GitHub skill into the vault, save a component snippet (e.g. from
  21st.dev), bootstrap global skill links, or audit agent-vault structure.
  DO NOT USE WHEN building websites, apps, videos, or marketing graphics.
---

# Vault Manager

Maintain `agent-vault` as a clean, agent-agnostic, strictly domain- and flavor-isolated skill library. Follow `AGENTS.md` (and keep `CLAUDE.md` mirrored).

## Conflict & Duplication Protocols (Mandatory)

### Rule A — Hygiene vs. Aesthetic Triage
When triaging `INBOX.md`, GitHub skills, YouTube links, or Reel notes:
- **General UI/UX hygiene** (spacing, contrast, form alignment, accessibility, anti-slop checks): extract **only** novel rules and merge them into that domain's `references/anti-slop-baseline.md`. **Never** create a duplicate audit/checklist file.
- **Distinct layout architecture, visual aesthetic, or interaction style:** save as a standalone preset `references/flavor-<slug>.md` and register it in that domain's **Flavor Selection Matrix**.

### Rule B — Strict One-Flavor Isolation
Every UI domain (`ui-editorial-web`, `ui-utilitarian-app`) MUST include a **Flavor Selection Matrix** and enforce: **load at most ONE `flavor-*.md` file per task** alongside `anti-slop-baseline.md`. Never blend multiple flavors unless the user explicitly asks for multiple design options (mapped 1-to-1: e.g., Option A = `flavor-editorial-journal`, Option B = `flavor-bento-saas`).

### Rule C — Flavor Lifecycle & Pruning
Every `references/flavor-*.md` file MUST start with YAML frontmatter:
```yaml
---
status: active # active | experimental | archived
vibe: "<concise aesthetic/interaction summary>"
libraries: ["<pkg-1>", "<pkg-2>"]
---
```
Mark weak or superseded flavors `status: archived` (and mark them archived in the matrix) instead of deleting history.

## Budget Guardrails

- Every `SKILL.md`: strictly **under 150 lines**; frontmatter `description`: **under 1,024 chars** with `USE WHEN` and `DO NOT USE WHEN`.
- Keep all docs agent-agnostic (compatible with Antigravity, Claude Code, OpenCode, Codex, and Cursor).

## Reference Routing Table

| Maintenance Task | Target Path | Load Condition |
| :--- | :--- | :--- |
| Triage raw links, notes, or Reel screenshots | `INBOX.md` + `inbox-media/` | User asks to triage/process inbox |
| Store a reusable 21st.dev / Reel component | `skills/ui-editorial-web/references/curated-components.md` | User asks to save a component snippet |
| Merge hygiene rules or add a flavor | `skills/<domain>/references/` + `SKILL.md` | Routing triaged knowledge or GitHub skills |
| Bootstrap links on a new OS | `BOOTSTRAP.md` + `scripts/` | User asks to bootstrap/link skills on a machine |

## Execution Workflow

1. **Triage `INBOX.md`:** Classify each **Pending** item into one domain, apply **Rule A** (`anti-slop-baseline.md` vs. `flavor-<slug>.md` with **Rule C** frontmatter) or store in `curated-components.md`, then move the item to **Processed Archive** with date and target path.
2. **Install GitHub Skill:** Strip prompt bloat, enforce `USE WHEN` / `DO NOT USE WHEN` (`<1,024` chars) and `<150` lines, and route details into `references/`.
3. **Audit Vault:** Check `<150` line and `<1,024` char budgets, `AGENTS.md`/`CLAUDE.md` sync, flavor frontmatter compliance, and symlink/junction health.
