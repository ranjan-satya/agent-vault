# Agent Vault

Personal, **agent-agnostic**, domain- and flavor-isolated global Agent Skills repository compatible with **Antigravity (App/CLI), Claude Code, OpenCode, Codex, and Cursor**.

Built to eliminate prompt pollution and aesthetic blending:
- **Domain Isolation:** Every `SKILL.md` uses strict `USE WHEN` / `DO NOT USE WHEN` frontmatter (`<1,024` chars) and stays under `150` lines.
- **One-Flavor Isolation:** UI domains separate universal hygiene (`references/anti-slop-baseline.md`) from aesthetic presets (`references/flavor-*.md`) and enforce loading **at most ONE** flavor per task.

## Repository Layout

```text
agent-vault/
├── AGENTS.md                   # Universal governance rules for all AI coding agents
├── CLAUDE.md                   # Mirror of AGENTS.md for Claude Code
├── BOOTSTRAP.md                # OS-detection & self-bootstrap runbook
├── INBOX.md                    # Staging queue for links, notes, and snippets
├── inbox-media/                # Screenshots from Instagram Reels, UIs, or posters
├── scripts/
│   ├── bootstrap-windows.ps1   # Windows junctions (.agents, .gemini, .claude)
│   └── bootstrap-unix.sh       # Linux/WSL2/macOS symlinks (+ .config/opencode)
└── skills/
    ├── ui-editorial-web/       # Portfolios, landing pages, Lenis, interactive SVGs
    ├── ui-utilitarian-app/     # Fast, dense app UIs, tables, forms, zero fluff
    ├── media-video-motion/     # Remotion templates, screen recordings, FFmpeg
    ├── brand-marketing-assets/ # Launch posters, OG cards, social graphics
    └── vault-manager/          # Triages INBOX.md (Rules A/B/C) & audits vault
```

## (a) Cloning & Bootstrapping on a New Machine

Clone the repo and either tell **any** AI agent *"Bootstrap this vault on this machine"* (it follows [BOOTSTRAP.md](./BOOTSTRAP.md)), or run the script directly:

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

Both scripts are idempotent and back up any existing non-symlink folders before creating links.

## (b) Capturing & Triaging Ideas in `INBOX.md`

1. Drop YouTube URLs, Instagram Reel links + short notes, GitHub skill repos, or 21st.dev snippets into [`INBOX.md`](./INBOX.md) under **Pending** (and screenshots into `inbox-media/`).
2. Open any AI agent and say:
   - *"Triage my inbox"*
   - *"Install `<github-skill-url>` into the right domain"*
   - *"Save this 21st.dev component into `ui-editorial-web`"*
3. `vault-manager` applies:
   - **Rule A:** General hygiene rules merge into `<domain>/references/anti-slop-baseline.md`; distinct aesthetics become `references/flavor-<slug>.md` with lifecycle frontmatter (**Rule C**: `active | experimental | archived`).
   - **Rule B:** UI domains never blend multiple flavors in one output.

## (c) Invoking Specific Flavors or Multi-Option Comparisons

Because UI skills enforce **One-Flavor Isolation**, agents automatically pick one matching flavor alongside `anti-slop-baseline.md`. You can also direct them explicitly in any AI client:

- **Single Flavor:**
  > *"Build my developer portfolio using `ui-editorial-web` with the `flavor-editorial-journal` flavor."*
- **Product / Technical Landing Page:**
  > *"Create a product launch page using `ui-editorial-web` (`flavor-bento-saas`)."*
- **Dense Functional App:**
  > *"Build this settings and ledger view using `ui-utilitarian-app` (`flavor-swiss-tabular`)."*
- **Explicit Multi-Option Comparison (1-to-1 Variant Mapping):**
  > *"Give me two distinct landing page concepts using `ui-editorial-web`: Option A using `flavor-editorial-journal`, and Option B using `flavor-bento-saas`."*
