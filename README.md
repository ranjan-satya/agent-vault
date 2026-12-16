# Agent Vault

Personal, **agent-agnostic**, domain- and flavor-isolated global **Skills + MCP Registry + Video OCR** repository compatible with **Antigravity (App/CLI), Claude Code, OpenCode, Codex, and Cursor**.

## Repository Layout

```text
agent-vault/
├── AGENTS.md                   # Universal governance rules for all AI coding agents
├── CLAUDE.md                   # Mirror of AGENTS.md for Claude Code
├── BOOTSTRAP.md                # OS-detection & self-bootstrap runbook
├── INBOX.md                    # Staging queue for links, notes, and snippets
├── inbox-media/                # Screenshots / video drops for INBOX triage
├── mcp/
│   └── registry.json           # Canonical cross-agent MCP registry (${ENV_VAR} safe)
├── scripts/
│   ├── bootstrap-windows.ps1   # Windows junctions + Antigravity/Claude/OpenCode MCP sync
│   └── bootstrap-unix.sh       # Linux/WSL2/macOS symlinks + MCP sync
└── skills/
    ├── ui-editorial-web/       # Portfolios, landing pages, Lenis, interactive SVGs
    ├── ui-utilitarian-app/     # Fast, dense app UIs, tables, forms, zero fluff
    ├── media-video-motion/     # Remotion templates, screen recordings, FFmpeg
    ├── brand-marketing-assets/ # Launch posters, OG cards, social graphics
    ├── mcp-ops/                # On-demand MCP toggling & @aceternity/@magicui usage
    └── vault-manager/          # Triages INBOX.md (Rules A/B/C) + Video Frame OCR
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

## (b) Unified MCP Registry (`mcp/registry.json`) & Secrets

- `shadcn` (`enabledByDefault: true`): Official shadcn MCP (`npx -y shadcn@latest mcp`), also serving `@aceternity/*` and `@magicui/*` namespaces configured in your project's `components.json`.
- `figma` (`enabledByDefault: true`): Official remote Figma MCP (`https://mcp.figma.com/mcp`).
- `21st` (`enabledByDefault: false`): Add `API_KEY_21ST=...` to gitignored `.env`, set `"enabledByDefault": true` in `mcp/registry.json`, and re-run the bootstrap script.
- `playwright` (`enabledByDefault: false`): Flip `"enabledByDefault": true` and re-run bootstrap when you need live browser inspection, then disable afterward to keep context lean.

## (c) Capturing & Triaging `INBOX.md` (+ 3-Tier Multilingual Video Intelligence)

1. Drop YouTube URLs, Instagram Reel links + filtering notes, GitHub skill repos, or 21st.dev snippets into [`INBOX.md`](./INBOX.md) under **Pending**.
2. Open any AI agent and say *"Triage my inbox"*.
   - `vault-manager` strictly honors your inline include/exclude notes first (e.g., skipping a 3D hero you asked to omit or summarizing without saving).
   - If a YouTube/Reel link or local video lacks transcript details (including Hindi, English, or mixed technical speech), `vault-manager` automatically runs `skills/vault-manager/scripts/extract_video_intel.py` via its `.venv`:
     1. **Tier 1:** Zero-download `yt-dlp` metadata, description links, and `en`/`hi` captions.
     2. **Tier 2:** Local multilingual audio transcription via `faster-whisper` (`int8`, automatic Hindi/English detection, no system FFmpeg needed).
     3. **Tier 3:** Scene-change keyframe extraction + `rapidocr-onnxruntime` OCR for burned-in repo URLs, skill names, and CLI commands.
   - **Rule A:** Hygiene rules merge into `<domain>/references/anti-slop-baseline.md`; distinct aesthetics become `references/flavor-<slug>.md` with lifecycle frontmatter (**Rule C**: `active | experimental | archived`).
   - **Rule B:** UI domains never blend multiple flavors in one output.

## (d) Invoking Specific Flavors or Multi-Option Comparisons

- **Single Flavor:** *"Build my developer portfolio using `ui-editorial-web` (`flavor-editorial-journal`)."*
- **Product / Technical Landing Page:** *"Create a product launch page using `ui-editorial-web` (`flavor-bento-saas`)."*
- **Dense Functional App:** *"Build this settings and ledger view using `ui-utilitarian-app` (`flavor-swiss-tabular`)."*
- **Multi-Option Comparison (1-to-1 Variant Mapping):** *"Give me two distinct landing page concepts using `ui-editorial-web`: Option A using `flavor-editorial-journal`, Option B using `flavor-bento-saas`."*
