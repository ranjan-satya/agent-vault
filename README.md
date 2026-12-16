# Agent Vault

Personal, **agent-agnostic**, domain- and flavor-isolated global **Skills + MCP Registry + Gatekeeper** repository compatible with **Antigravity (App/CLI), Claude Code, OpenCode, Codex, and Cursor**.

## Repository Layout

```text
agent-vault/
├── AGENTS.md                   # Universal governance + 2-phase gatekeeper rules
├── CLAUDE.md                   # Mirror of AGENTS.md for Claude Code
├── BOOTSTRAP.md                # OS-detection & self-bootstrap runbook
├── INBOX.md                    # Staging queue for links, notes, and snippets
├── inbox-media/                # Screenshots / video drops for INBOX triage
├── mcp/
│   └── registry.json           # Canonical cross-agent MCP registry (${ENV_VAR} safe)
├── agents/                     # Read-only custom subagents (linked globally)
│   ├── design-critic.md        # @design-critic (UI/UX & baseline critique)
│   ├── architecture-auditor.md # @architecture-auditor (state, coupling, bloat audit)
│   └── first-principles-mentor.md # @first-principles-mentor (deep runtime explanations)
├── scripts/
│   ├── bootstrap-windows.ps1   # Windows junctions + Antigravity/Claude/OpenCode MCP sync
│   └── bootstrap-unix.sh       # Linux/WSL2/macOS symlinks + MCP sync
└── skills/
    ├── ui-editorial-web/       # Portfolios, landing pages, Lenis, interactive SVGs
    ├── ui-utilitarian-app/     # Fast, dense app UIs, tables, forms, zero fluff
    ├── media-video-motion/     # Remotion, FFmpeg, Premiere Pro NLE & on-demand Blender 3D
    ├── brand-marketing-assets/ # Launch posters, OG cards, social graphics
    ├── mcp-ops/                # On-demand MCP toggling & @aceternity/@magicui usage
    └── vault-manager/          # 2-phase gatekeeper, INBOX triage & Video Intel OCR
```

## (a) Cloning & Bootstrapping on a New Machine

Clone the repo and either tell **any** AI agent *"Bootstrap this vault on this machine"* (follows [BOOTSTRAP.md](./BOOTSTRAP.md)), or run:

- **Windows (PowerShell):**
  ```powershell
  git clone <your-repo-url> agent-vault
  cd agent-vault
  powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap-windows.ps1
  ```
- **Linux / WSL2 / macOS (Bash):**
  ```bash
  git clone <your-repo-url> agent-vault
  cd agent-vault
  chmod +x ./scripts/bootstrap-unix.sh
  ./scripts/bootstrap-unix.sh
  ```

Both scripts idempotently link `skills/` and merge `mcp/registry.json` (with `.env` substitution) into Antigravity, Claude Code, and OpenCode while preserving existing servers and auth tokens.

## (b) Unified MCP Registry (`mcp/registry.json`)

- `shadcn` (`enabledByDefault: true`): Official shadcn MCP (`npx -y shadcn@latest mcp`), also serving `@aceternity/*` and `@magicui/*` namespaces via `components.json`.
- `figma` (`enabledByDefault: true`): Official remote Figma MCP (`https://mcp.figma.com/mcp`).
- `21st` (`enabledByDefault: false`): Add `API_KEY_21ST=...` to gitignored `.env`, set `"enabledByDefault": true`, and re-run bootstrap.
- **Specialized / Heavy Servers (`enabledByDefault: false`):** `playwright`, plus any future `blender` (`mcp-for-blender`) or `premiere-pro-mcp` servers, stay disabled until explicitly needed so they never bloat everyday coding context.

## (c) Gatekeeper Triage Flow ("Honest Verdict -> Approval -> Install")

1. Drop YouTube URLs, Instagram Reel links + filtering notes, GitHub repos, or snippets into [`INBOX.md`](./INBOX.md) under **Pending** (or paste a link directly in chat).
2. Open any AI agent and say *"Evaluate this link"* or *"Triage my inbox"*:
   - **Phase 1 — Critical Audit (Read-Only):** `vault-manager` honors your include/exclude notes, escalates to `extract_video_intel.py` (captions -> `faster-whisper` Hindi/English speech -> `rapidocr-onnxruntime` scene OCR) when needed, audits existing `skills/` and `mcp/registry.json` for overlap, checks web/maintenance health, and presents an **Honest Verdict** (`Add`, `Merge partial rules only`, or `Skip`) before **stopping for your confirmation**.
   - **Phase 2 — Guided Install:** Only after you confirm, `vault-manager` installs under Rules A/B/C, updates `mcp/registry.json` (`enabledByDefault: false` for heavy tools), re-runs bootstrap, and lists any manual GUI steps (desktop installs, Blender `.py` addons, Adobe CEP panels, or API keys).

## (d) Invoking Specific Flavors or Multi-Option Comparisons

- **Single Flavor:** *"Build my developer portfolio using `ui-editorial-web` (`flavor-editorial-journal`)."*
- **Product / Technical Landing Page:** *"Create a product launch page using `ui-editorial-web` (`flavor-bento-saas`)."*
- **Dense Functional App:** *"Build this ledger view using `ui-utilitarian-app` (`flavor-swiss-tabular`)."*
- **3D / NLE Work (On-Demand References):** *"Create a Blender product studio rig using `media-video-motion` (`blender-scene-workflow.md`)"* or *"Prep a Premiere timeline edit via `media-video-motion`."*
- **Multi-Option Comparison (1-to-1 Variant Mapping):** *"Give me two distinct landing page concepts using `ui-editorial-web`: Option A using `flavor-editorial-journal`, Option B using `flavor-bento-saas`."*

## (e) Read-Only Custom Subagents (`agents/`)

All three agents are strictly **read-only** (`subagent: true`, `mainAgent: true`) and never modify workspace files:

- **`@design-critic`:** Audits layouts, typography hierarchy, token consistency, and visual clutter against `ui-editorial-web` or `ui-utilitarian-app` baseline rules (plus Figma/Playwright inspection if active).
- **`@architecture-auditor`:** Reviews code structure, state determinism, silent fallbacks, edge cases, and dependency bloat like a senior systems engineer.
- **`@first-principles-mentor`:** Explains runtime mechanics, data flow, and architectural trade-offs for generated code or frameworks from first principles.
