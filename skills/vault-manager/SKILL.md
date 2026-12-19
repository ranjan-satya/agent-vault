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

Protect `agent-vault` from bloat, overlap, domain fragmentation, and unvetted tools. Follow `AGENTS.md` (keep `CLAUDE.md` synced).

## Mandatory 2-Phase Gatekeeper Workflow

Whenever the user pastes a YouTube/Reel/GitHub/tool link in chat or asks to triage `INBOX.md`, **DO NOT** create skills, edit `mcp/registry.json`, or install packages right away. Execute Phase 1 first and **WAIT** for approval:

### Phase 1 — Critical Audit (Read-Only)
1. **Extract & Honor Filtering Notes:** Read inline include/exclude notes first (e.g., *"only take the navbar animation, skip the 3D hero"* or *"just summarize"*). For videos lacking full transcripts/details (Hindi/English/mixed), run `extract_video_intel.py` via `.venv`:
   - Windows: `.\skills\vault-manager\scripts\.venv\Scripts\python.exe .\skills\vault-manager\scripts\extract_video_intel.py "<url_or_path>"`
   - Unix/WSL2/macOS: `./skills/vault-manager/scripts/.venv/bin/python ./skills/vault-manager/scripts/extract_video_intel.py "<url_or_path>"`
   - **Visual Frame Verification:** Whenever transcript + OCR leave a demonstrated UI effect or motion ambiguous, dump 1–2s keyframe pairs at those timestamps (`--frames-at "MM:SS,..." --frames-dir <scratch>`) and inspect them visually before writing the Verdict (delete temp frames afterward).
2. **Overlap & Taxonomy Fit Audit:** Check existing `skills/` and `mcp/registry.json` for overlap, and test whether the item fits cleanly inside an existing domain's `references/` or `mcp/registry.json`.
3. **Web Due Diligence:** Search the web for community feedback, maintenance health, context-token overhead, and hidden paywalls/OS prerequisites.
4. **Present the Honest Verdict:** Output a concise summary covering:
   - **(a) What it adds:** Concrete new capability (excluding anything skipped by user notes).
   - **(b) Overlap & Domain Fit:** What `agent-vault` already covers, plus **ambiguity check**: if the item spans two domains or fits no existing domain cleanly, explicitly flag the ambiguity and present placement options (e.g., *Option A: `references/<slug>.md` inside `<existing-domain>`* vs. *Option B: new top-level `<proposed-domain>` if clustering future tools*) with routing-accuracy pros/cons.
   - **(c) Pros, cons & health:** Maintenance status, token bloat, paywalls, or OS/GUI dependencies.
   - **(d) Recommendation:** Direct call — `Add`, `Merge partial rules only`, or `Skip`.
5. **STOP & Ask for Confirmation:** Never mutate files or create a new domain until the user approves.

### Phase 2 — Guided Installation (Only After User Approves)
1. **Domain Taxonomy Lock:** Never create a new directory under `skills/` automatically. Prefer existing `skills/<domain>/references/` or `mcp/registry.json` (`mcp-ops`). Only create a new top-level domain if no existing domain fits without diluting its `USE WHEN / DO NOT USE WHEN` boundaries AND the user explicitly approves the new folder name—then immediately update neighboring domains' `DO NOT USE WHEN` clauses for mutual exclusivity.
2. **Apply Rules A, B, C & Reference Routing:**
   - **Rule A (Hygiene vs. Aesthetic):** General UI/UX hygiene merges into `<domain>/references/anti-slop-baseline.md` (no duplicate audit files). Universal component micro-interactions (e.g., toggle stretch-and-squash, tab-switcher pill slide) merge into `skills/ui-editorial-web/references/motion-craft.md` (**Standard Component Interaction Defaults**). External inspiration sites & named interactive patterns go into `skills/ui-editorial-web/references/design-references.md`. Macro hero/page aesthetics become `references/flavor-<slug>.md` and register in the domain's **Flavor Selection Matrix**.
   - **Rule B (One-Flavor Isolation):** UI domains load at most ONE `flavor-*.md` per task unless 1-to-1 options are requested.
   - **Rule C (Lifecycle Frontmatter):** Every `flavor-*.md` begins with `status: active | experimental | archived`, `vibe`, and `libraries`.
   - **MCP Servers:** Add approved MCPs to `mcp/registry.json` using `${ENV_VAR}` placeholders, defaulting heavy/specialized servers (Blender, Premiere Pro, Playwright) to `"enabledByDefault": false`.
3. **Sync & Report Manual Actions:** Re-run `scripts/bootstrap-windows.ps1` or `scripts/bootstrap-unix.sh`, and explicitly list any manual/GUI steps (desktop installs, Blender `.py` addons, Adobe CEP panels, API keys/OAuth, or blocked URLs).

## Budget Guardrails & Reference Routing

- Keep every `SKILL.md` strictly **under 150 lines** and `description` **under 1,024 chars** (`USE WHEN` / `DO NOT USE WHEN`).

| Maintenance Task | Target Path | Load Condition |
| :--- | :--- | :--- |
| Triage raw links, notes, or Reel media | `INBOX.md` + `inbox-media/` | User asks to triage/process inbox |
| Extract captions, Hindi/English speech & OCR | `scripts/extract_video_intel.py` | Video lacks transcript or technical details/URLs |
| Store inspiration sites or named patterns | `skills/ui-editorial-web/references/design-references.md` | Approved website or interaction reference |
| Store universal component motion defaults | `skills/ui-editorial-web/references/motion-craft.md` | Approved general component animation (toggles, tabs, etc.) |
| Store a curated 21st.dev / Reel code snippet | `skills/ui-editorial-web/references/curated-components.md` | Approved editorial web snippet |
| Sync MCP registry or toggle servers | `mcp/registry.json` + `scripts/` | Installing/toggling an approved MCP |
