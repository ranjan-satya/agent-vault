# Bootstrap Runbook (Any OS, Any AI Agent)

When the user asks **"Bootstrap this vault on this machine"** (or after cloning `agent-vault` onto a new computer), detect the operating system and execute the matching idempotent linking + MCP compilation script below.

## Step 1: Detect the Operating System

- **Windows (PowerShell / cmd):** `$env:OS -eq 'Windows_NT'` or `uname` unavailable.
  - Note: If running inside **WSL2** (`/proc/version` contains `Microsoft` or `microsoft`), treat it as **Unix/WSL2** for Linux-side agents, AND optionally run the Windows script from PowerShell if Windows-native agents are also used.
- **macOS:** `uname -s` returns `Darwin`.
- **Linux / WSL2:** `uname -s` returns `Linux`.

## Step 2: Optional Secrets (`.env`)

Before running the script, if the user wants the `21st` MCP server enabled, ensure `API_KEY_21ST=<key>` is placed in gitignored `.env` at the repo root (or exported in the OS environment) and `"enabledByDefault": true` is set in `mcp/registry.json`.

## Step 3: Run the Matching Bootstrap Script

### Option A — Windows (PowerShell)

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap-windows.ps1
```

1. Creates directory junctions (`mklink /J`) from `<repo>\skills` to:
   - `%USERPROFILE%\.agents\skills` *(Universal standard: Antigravity, OpenCode, Codex, Cursor)*
   - `%USERPROFILE%\.gemini\config\skills` *(Antigravity primary global path)*
   - `%USERPROFILE%\.claude\skills` *(Claude Code)*
2. Creates directory junctions (`mklink /J`) from `<repo>\agents` to:
   - `%USERPROFILE%\.gemini\config\agents` *(Antigravity App & CLI)*
   - `%USERPROFILE%\.claude\agents` *(Claude Code)*
   - `%USERPROFILE%\.config\opencode\agent` *(OpenCode)*
3. Compiles `mcp/registry.json` (wrapping `npx` with `cmd /c npx` on Windows) into:
   - `%USERPROFILE%\.gemini\config\mcp_config.json` *(Antigravity — `serverUrl`, `"disabled": true`)*
   - `%USERPROFILE%\.claude.json` *(Claude Code — `url`)*
   - `%USERPROFILE%\.config\opencode\opencode.json` *(OpenCode)*

### Option B — Linux / WSL2 / macOS (Bash)

```bash
chmod +x ./scripts/bootstrap-unix.sh
./scripts/bootstrap-unix.sh
```

1. Creates symlinks (`ln -sfn`) from `<repo>/skills` to `$HOME/.agents/skills`, `$HOME/.gemini/config/skills`, `$HOME/.claude/skills`, and `$HOME/.config/opencode/skills`, and from `<repo>/agents` to `$HOME/.gemini/config/agents`, `$HOME/.claude/agents`, and `$HOME/.config/opencode/agent`.
2. Compiles `mcp/registry.json` into Antigravity, Claude Code, and OpenCode configs.

## Step 4: Optional Video Frame OCR Setup (On New Machines)

```powershell
# Windows example (from repo root)
python -m venv .\skills\vault-manager\scripts\.venv
.\skills\vault-manager\scripts\.venv\Scripts\pip install -r .\skills\vault-manager\scripts\requirements.txt
```

```bash
# Linux / macOS / WSL2 example
python3 -m venv ./skills/vault-manager/scripts/.venv
./skills/vault-manager/scripts/.venv/bin/pip install -r ./skills/vault-manager/scripts/requirements.txt
```

## Step 5: Safety & Verification

1. Both bootstrap scripts **preserve existing user data**: existing non-link skill folders are backed up to `<target>.backup.<timestamp>`, and existing MCP servers/auth tokens in client configs are preserved.
2. Confirm the script reports all linked skill paths and synced MCP config files cleanly.
