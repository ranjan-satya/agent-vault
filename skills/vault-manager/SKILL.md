---
name: vault-manager
description: >-
  Opinionated gatekeeper and triage utility for the agent-vault repository.
  USE ONLY WHEN the user pastes a link to evaluate, asks to process/triage
  INBOX.md, install or categorize a GitHub skill or MCP server, save a
  component snippet, bootstrap global links, or audit agent-vault structure.
  DO NOT USE WHEN building websites, apps, 3D scenes, videos, or marketing assets.
---

# Vault Manager (Gatekeeper & Triage)

Protect `agent-vault` from bloat, overlap, and unvetted tools. Follow `AGENTS.md` (keep `CLAUDE.md` synced).

## Mandatory 2-Phase Gatekeeper Workflow

Whenever the user pastes a YouTube/Reel/GitHub/tool link in chat or asks to triage `INBOX.md`, **DO NOT** create skills, edit `mcp/registry.json`, or install packages right away. Execute Phase 1 first and **WAIT** for approval:

### Phase 1 — Critical Audit (Read-Only)
1. **Extract & Honor Filtering Notes:** Read any inline include/exclude notes first (e.g., *"only take the navbar animation, skip the 3D hero"* or *"just summarize"*). For videos lacking full transcripts/details (Hindi/English/mixed), run `extract_video_intel.py` via `.venv`:
   - Windows: `.\skills\vault-manager\scripts\.venv\Scripts\python.exe .\skills\vault-manager\scripts\extract_video_intel.py "<url_or_path>"`
   - Unix/WSL2/macOS: `./skills/vault-manager/scripts/.venv/bin/python ./skills/vault-manager/scripts/extract_video_intel.py "<url_or_path>"`
   For GitHub links, inspect README, skill/MCP source, dependencies, and tool count.
2. **Overlap & Redundancy Audit:** Check existing `skills/` and `mcp/registry.json` to see what this duplicates or conflicts with.
3. **Web Due Diligence:** Search the web for community feedback, maintenance health (recent commits, open issues), context-token overhead, and hidden paywalls/OS prerequisites.
4. **Present the Honest Verdict:** Output a concise 4-part summary:
   - **(a) What it adds:** Concrete new capability (excluding anything the user asked to skip).
   - **(b) Overlap:** What `agent-vault` already covers.
   - **(c) Pros, cons & health:** Maintenance status, token bloat, paywalls, or fragile dependencies.
   - **(d) Recommendation:** Direct call — `Add`, `Merge partial rules only`, or `Skip`.
5. **STOP & Ask for Confirmation:** Do not mutate any vault file or config until the user approves.

### Phase 2 — Guided Installation (Only After User Approves)
1. **Apply Rules A, B, and C:**
   - **Rule A (Hygiene vs. Aesthetic):** General UI/UX hygiene merges into `<domain>/references/anti-slop-baseline.md` (never create duplicate audit files). Distinct visual/layout aesthetics become `references/flavor-<slug>.md` and register in the domain's **Flavor Selection Matrix**.
   - **Rule B (One-Flavor Isolation):** UI domains load at most ONE `flavor-*.md` per task unless 1-to-1 options are requested.
   - **Rule C (Lifecycle Frontmatter):** Every `flavor-*.md` begins with `status: active | experimental | archived`, `vibe`, and `libraries`.
   - **MCP Servers:** Add approved MCPs to `mcp/registry.json` using `${ENV_VAR}` placeholders. Heavy or specialized servers (e.g., Blender, Premiere Pro, Playwright) MUST default to `"enabledByDefault": false`.
2. **Sync Bootstrap Links:** Re-run `scripts/bootstrap-windows.ps1` or `scripts/bootstrap-unix.sh` so global skill links and agent MCP configs stay synced.
3. **Explicit Manual-Action Report:** List every step requiring human/GUI action (e.g., installing desktop software like Blender or Premiere Pro, enabling a Blender `.py` addon or Adobe CEP panel inside the GUI, browser OAuth/API keys, or blocked URLs).

## Budget Guardrails & Reference Routing

- Keep every `SKILL.md` strictly **under 150 lines** and `description` **under 1,024 chars** (`USE WHEN` / `DO NOT USE WHEN`).

| Maintenance Task | Target Path | Load Condition |
| :--- | :--- | :--- |
| Triage raw links, notes, or Reel media | `INBOX.md` + `inbox-media/` | User asks to triage/process inbox |
| Extract captions, Hindi/English speech & OCR | `scripts/extract_video_intel.py` | Video lacks transcript or technical details/URLs |
| Store a curated 21st.dev / Reel snippet | `skills/ui-editorial-web/references/curated-components.md` | Approved editorial web snippet |
| Sync MCP registry or toggle servers | `mcp/registry.json` + `scripts/` | Installing/toggling an approved MCP |
