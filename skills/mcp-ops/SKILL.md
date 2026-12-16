---
name: mcp-ops
description: >-
  On-demand MCP server operations, registry toggling, and UI component registry
  usage across Antigravity, Claude Code, and OpenCode.
  USE WHEN enabling or disabling MCP servers (e.g. playwright, 21st), syncing
  mcp/registry.json, or fetching @aceternity/* and @magicui/* components via the
  shadcn MCP server and components.json.
  DO NOT USE WHEN designing layouts/flavors, editing videos, or triaging INBOX.md.
---

# MCP Operations & Registry Workflow

Manage MCP servers leanly so unused tool schemas never pollute agent context.

## 1. Enable / Disable On-Demand Servers (`playwright`, `21st`)

Keep heavy or key-gated servers (`playwright`, `21st`) disabled until needed, and disable `playwright` again after browser verification finishes.

### Toggle Globally via `agent-vault` (Recommended)
1. In `mcp/registry.json`, flip `"enabledByDefault": true` (or `false` to unload) for `playwright` or `21st`.
   - For `21st`, ensure `API_KEY_21ST=<your-key>` is present in gitignored `agent-vault/.env` (or OS environment) first.
2. Re-run the OS bootstrap script so all agent configs stay in sync:
   - Windows: `powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap-windows.ps1`
   - Linux/WSL2/macOS: `./scripts/bootstrap-unix.sh`
3. Reload/restart the MCP client if it does not hot-reload config changes.

### Per-Client Disable Semantics
- **Antigravity (`~/.gemini/config/mcp_config.json`):** Sets `"disabled": true` on disabled servers (preserves entry without loading tools).
- **Claude Code (`~/.claude.json`):** Sets `"disabled": true` or removes inactive runtime flags while keeping registry definitions tidy.
- **OpenCode (`~/.config/opencode/opencode.json`):** Sets `"enabled": false` under `mcp.<name>`.

## 2. Using `@aceternity/*` & `@magicui/*` via `shadcn` MCP

The `shadcn` MCP server (`npx -y shadcn@latest mcp`) reads project-level `components.json` registries directly—no separate Aceternity or Magic UI MCP servers are needed.

Add these namespaces to the target project's `components.json`:
```json
{
  "registries": {
    "@aceternity": "https://ui.aceternity.com/registry/{name}.json",
    "@magicui": "https://magicui.design/r/{name}.json"
  }
}
```

Then ask the `shadcn` MCP tools for components by namespace, e.g.:
- `@aceternity/bento-grid`, `@magicui/blur-fade`, `@magicui/shimmer-button`
- **Project Awareness (`components.json`):** Always inspect `components.json` (`style`, `tailwind.config`/version, `rsc`, `iconLibrary`, `aliases`, `registries`) before generating or installing blocks (`npx shadcn@latest add <item>`), so generated code matches the repo's exact Tailwind/Radix/icon setup.
- **Guardrail:** Always filter fetched components through the active UI domain skill (`ui-editorial-web` or `ui-utilitarian-app`) and its **One-Flavor Isolation** + `anti-slop-baseline.md` rules before shipping.
