# Bootstrap Runbook (Any OS, Any AI Agent)

When the user asks **"Bootstrap this vault on this machine"** (or after cloning `agent-vault` onto a new computer), detect the operating system and execute the matching idempotent linking script below.

## Step 1: Detect the Operating System

- **Windows (PowerShell / cmd):** `$env:OS -eq 'Windows_NT'` or `uname` unavailable.
  - Note: If running inside **WSL2** (`/proc/version` contains `Microsoft` or `microsoft`), treat it as **Unix/WSL2** for Linux-side agents, AND optionally run the Windows script from PowerShell if Windows-native agents are also used.
- **macOS:** `uname -s` returns `Darwin`.
- **Linux / WSL2:** `uname -s` returns `Linux`.

## Step 2: Run the Matching Bootstrap Script

### Option A — Windows (PowerShell)

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap-windows.ps1
```

Creates directory junctions (`mklink /J`) from `<repo>\skills` to:
- `%USERPROFILE%\.agents\skills` *(Universal standard: Antigravity, OpenCode, Codex, Cursor)*
- `%USERPROFILE%\.gemini\config\skills` *(Antigravity primary global path)*
- `%USERPROFILE%\.claude\skills` *(Claude Code)*

### Option B — Linux / WSL2 / macOS (Bash)

```bash
chmod +x ./scripts/bootstrap-unix.sh
./scripts/bootstrap-unix.sh
```

Creates symlinks (`ln -sfn`) from `<repo>/skills` to:
- `$HOME/.agents/skills`
- `$HOME/.gemini/config/skills`
- `$HOME/.claude/skills`
- `$HOME/.config/opencode/skills`

## Step 3: Safety & Verification

1. Both scripts **never delete existing user files**: any non-symlink/non-junction directory found at a target path is automatically moved to `<target>.backup.<timestamp>`.
2. Confirm the script prints `OK` / `LINKED` for every target and lists all discovered skills (`brand-marketing-assets`, `media-video-motion`, `ui-editorial-web`, `ui-utilitarian-app`, `vault-manager`).
3. Report the linked paths and any created backups to the user.
