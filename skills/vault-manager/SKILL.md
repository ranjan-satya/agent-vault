---
name: vault-manager
description: >-
  Maintenance and triage utility for the agent-agnostic agent-vault repository.
  USE ONLY WHEN the user explicitly asks to process/triage INBOX.md, install or
  categorize a GitHub skill into the vault, save a component snippet (e.g. from
  21st.dev), bootstrap global skill/MCP links, or audit agent-vault structure.
  DO NOT USE WHEN building websites, apps, videos, or marketing graphics.
---

# Vault Manager

Maintain `agent-vault` as a clean, agent-agnostic, strictly domain- and flavor-isolated skill & MCP library. Follow `AGENTS.md` (keep `CLAUDE.md` synced).

## Conflict & Duplication Protocols (Mandatory)

### Rule A — Hygiene vs. Aesthetic Triage
- **General UI/UX hygiene** (spacing, contrast, form alignment, accessibility, anti-slop checks): extract **only** novel rules and merge into `<domain>/references/anti-slop-baseline.md`. Never create duplicate audit files.
- **Distinct layout architecture, visual aesthetic, or interaction style:** save as `references/flavor-<slug>.md` and register it in that domain's **Flavor Selection Matrix**.

### Rule B — Strict One-Flavor Isolation
Every UI domain (`ui-editorial-web`, `ui-utilitarian-app`) enforces loading **at most ONE** `flavor-*.md` per task alongside `anti-slop-baseline.md` (unless the user explicitly asks for distinct 1-to-1 options).

### Rule C — Flavor Lifecycle & Pruning
Every `references/flavor-*.md` starts with YAML frontmatter (`status: active | experimental | archived`, `vibe`, `libraries`). Archive weak flavors instead of deleting history.

## Video Frame OCR Fallback (YouTube / Reels)

When triaging `INBOX.md` and a YouTube URL or local video (`inbox-media/*.mp4`) lacks a transcript or hides repo names/URLs/prompts in on-screen text, invoke the local `.venv` OCR extractor:
- Windows: `.\skills\vault-manager\scripts\.venv\Scripts\python.exe .\skills\vault-manager\scripts\extract_video_overlays.py "<url-or-path>"`
- Unix/macOS/WSL2: `./skills/vault-manager/scripts/.venv/bin/python ./skills/vault-manager/scripts/extract_video_overlays.py "<url-or-path>"`

## Budget Guardrails

- Every `SKILL.md`: strictly **under 150 lines**; frontmatter `description`: **under 1,024 chars** with `USE WHEN` and `DO NOT USE WHEN`.
- Keep all docs agent-agnostic (Antigravity, Claude Code, OpenCode, Codex, Cursor).

## Reference Routing Table

| Maintenance Task | Target Path | Load Condition |
| :--- | :--- | :--- |
| Triage raw links, notes, or Reel media | `INBOX.md` + `inbox-media/` | User asks to triage/process inbox |
| Extract on-screen text from video | `scripts/extract_video_overlays.py` | Video lacks transcript or shows code/URLs on screen |
| Store a reusable 21st.dev / Reel component | `skills/ui-editorial-web/references/curated-components.md` | User asks to save a component snippet |
| Merge hygiene rules or add a flavor | `skills/<domain>/references/` + `SKILL.md` | Routing triaged knowledge or GitHub skills |
| Bootstrap skills & MCP links on any OS | `BOOTSTRAP.md` + `scripts/` + `mcp/registry.json` | User asks to bootstrap/sync links or MCP configs |

## Execution Workflow

1. **Triage `INBOX.md`:** Inspect `Pending` items (run `extract_video_overlays.py` when a video lacks transcript details), route into one domain under **Rule A/B/C**, and archive processed entries with date and target path.
2. **Install GitHub Skill:** Strip fluff, enforce `USE WHEN` / `DO NOT USE WHEN` (`<1,024` chars) and `<150` lines, and move heavy docs to `references/`.
3. **Audit Vault:** Check `<150` line / `<1,024` char budgets, `AGENTS.md`/`CLAUDE.md` sync, flavor frontmatter, and global skill + MCP links.
