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

## Filtering & Escalation Rules (Mandatory)

1. **Honor Filtering Notes First:** Before saving or editing any skill, read every inline user note next to the link in `INBOX.md` or chat (e.g., *"only take the navbar animation, skip the 3D hero"* or *"do not add this skill, just summarize it"*). Strictly **exclude** anything the user asked to skip.
2. **Automatic 3-Tier Video Escalation:** Check metadata/captions first; if the skill name, repo URL, or technical steps are missing—or if the video is spoken in Hindi/English without captions—automatically run the `.venv` 3-tier extractor (`yt-dlp` captions -> `faster-whisper` multilingual transcription -> scene-change `rapidocr-onnxruntime` OCR) before classifying:
   - Windows: `.\skills\vault-manager\scripts\.venv\Scripts\python.exe .\skills\vault-manager\scripts\extract_video_intel.py "<url_or_path>"`
   - Unix/WSL2/macOS: `./skills/vault-manager/scripts/.venv/bin/python ./skills/vault-manager/scripts/extract_video_intel.py "<url_or_path>"`

## Conflict & Duplication Protocols

- **Rule A (Hygiene vs. Aesthetic Triage):** General UI/UX hygiene merges into `<domain>/references/anti-slop-baseline.md` (no duplicate audit files). Distinct layout architectures or aesthetics become `references/flavor-<slug>.md` and register in that domain's **Flavor Selection Matrix**.
- **Rule B (One-Flavor Isolation):** UI domains (`ui-editorial-web`, `ui-utilitarian-app`) load **at most ONE** `flavor-*.md` per task alongside `anti-slop-baseline.md` unless explicit 1-to-1 variants are requested.
- **Rule C (Lifecycle Frontmatter):** Every `references/flavor-*.md` starts with `status: active | experimental | archived`, `vibe`, and `libraries`. Archive weak flavors instead of deleting history.

## Budget Guardrails

- Every `SKILL.md`: strictly **under 150 lines**; frontmatter `description`: **under 1,024 chars** with `USE WHEN` and `DO NOT USE WHEN`.

## Reference Routing Table

| Maintenance Task | Target Path | Load Condition |
| :--- | :--- | :--- |
| Triage raw links, notes, or Reel media | `INBOX.md` + `inbox-media/` | User asks to triage/process inbox |
| Extract captions, Hindi/English speech & OCR | `scripts/extract_video_intel.py` | Video lacks transcript or technical details/URLs |
| Store a reusable 21st.dev / Reel component | `skills/ui-editorial-web/references/curated-components.md` | User asks to save a component snippet |
| Merge hygiene rules or add a flavor | `skills/<domain>/references/` + `SKILL.md` | Routing triaged knowledge or GitHub skills |
| Bootstrap skills & MCP links on any OS | `BOOTSTRAP.md` + `scripts/` + `mcp/registry.json` | User asks to bootstrap/sync links or MCP configs |

## Execution Workflow

1. **Read Notes & Escalate:** Read user filtering notes, inspect media/metadata, and run `extract_video_intel.py` when captions/details are missing.
2. **Filter & Route:** Strip excluded parts per user notes, apply **Rules A/B/C**, and save only the distilled essence into the matching domain.
3. **Archive & Audit:** Move processed `INBOX.md` items to **Processed Archive** and verify `<150` line / `<1,024` char budgets.
