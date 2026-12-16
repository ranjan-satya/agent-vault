#!/usr/bin/env bash
set -euo pipefail

# Idempotently links agent-vault/skills + agents and compiles mcp/registry.json
# into Antigravity, Claude Code, and OpenCode configs on Linux, WSL2, and macOS.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SOURCE_SKILLS="$REPO_DIR/skills"
SOURCE_AGENTS="$REPO_DIR/agents"
REGISTRY_PATH="$REPO_DIR/mcp/registry.json"
ENV_FILE="$REPO_DIR/.env"

if [ ! -d "$SOURCE_SKILLS" ]; then
  echo "Error: Source skills directory not found: $SOURCE_SKILLS" >&2
  exit 1
fi
if [ ! -d "$SOURCE_AGENTS" ]; then
  echo "Error: Source agents directory not found: $SOURCE_AGENTS" >&2
  exit 1
fi
if [ ! -f "$REGISTRY_PATH" ]; then
  echo "Error: MCP registry not found: $REGISTRY_PATH" >&2
  exit 1
fi

OS_NAME="$(uname -s)"
IS_WSL="false"
if grep -qiE "microsoft|wsl" /proc/version 2>/dev/null; then
  IS_WSL="true"
fi

TIMESTAMP="$(date +%Y%m%d-%H%M%S)"

link_targets() {
  local source_dir="$1"
  shift
  for entry in "$@"; do
    local label="${entry%%|*}"
    local target="${entry#*|}"
    local parent
    parent="$(dirname "$target")"
    local backup_note="-"
    local status=""

    mkdir -p "$parent"

    if [ -L "$target" ]; then
      local current
      current="$(readlink "$target" || true)"
      if [ "$current" = "$source_dir" ]; then
        status="OK (Already Linked)"
      else
        ln -sfn "$source_dir" "$target"
        status="RELINKED"
      fi
    elif [ -e "$target" ]; then
      local backup_path="${target}.backup.${TIMESTAMP}"
      mv "$target" "$backup_path"
      backup_note="$backup_path"
      ln -sfn "$source_dir" "$target"
      status="BACKED_UP_AND_LINKED"
    else
      ln -sfn "$source_dir" "$target"
      status="LINKED"
    fi

    local resolved
    resolved="$(readlink "$target" || echo "ERROR")"
    printf "%-28s | %-20s | %s -> %s (backup: %s)\n" "$label" "$status" "$target" "$resolved" "$backup_note"
  done
}

echo ""
echo "=== Agent Vault Unix Bootstrap: Skills ($OS_NAME, WSL=$IS_WSL) ==="
echo "Source: $SOURCE_SKILLS"
echo ""

link_targets "$SOURCE_SKILLS" \
  "Universal (.agents)|$HOME/.agents/skills" \
  "Antigravity (.gemini)|$HOME/.gemini/config/skills" \
  "Claude Code (.claude)|$HOME/.claude/skills" \
  "OpenCode (.config/opencode)|$HOME/.config/opencode/skills"

echo ""
echo "=== Discovered Global Skills ==="
for skill_dir in "$SOURCE_SKILLS"/*/; do
  if [ -f "${skill_dir}SKILL.md" ]; then
    echo " - $(basename "$skill_dir")"
  fi
done

echo ""
echo "=== Agent Vault Unix Bootstrap: Subagents ==="
echo "Source: $SOURCE_AGENTS"
echo ""

link_targets "$SOURCE_AGENTS" \
  "Antigravity (.gemini)|$HOME/.gemini/config/agents" \
  "Claude Code (.claude)|$HOME/.claude/agents" \
  "OpenCode (.config/opencode)|$HOME/.config/opencode/agent"

echo ""
echo "=== Discovered Global Subagents ==="
for agent_file in "$SOURCE_AGENTS"/*.md; do
  if [ -f "$agent_file" ]; then
    echo " - @$(basename "$agent_file" .md)"
  fi
done

echo ""
echo "=== Agent Vault Unix Bootstrap: MCP Servers ==="

if command -v python3 >/dev/null 2>&1; then
  python3 - "$REGISTRY_PATH" "$ENV_FILE" "$HOME" <<'PYEOF'
import json, os, re, sys
from pathlib import Path

registry_path, env_path, home_dir = Path(sys.argv[1]), Path(sys.argv[2]), Path(sys.argv[3])

env_map = {}
if env_path.is_file():
    for raw_line in env_path.read_text(encoding="utf-8").splitlines():
        line = raw_line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        k, v = line.split("=", 1)
        env_map[k.strip()] = v.strip().strip('"').strip("'")

def resolve_vars(text, missing):
    if not isinstance(text, str):
        return text
    def repl(match):
        var = match.group(1)
        val = os.environ.get(var) or env_map.get(var)
        if val:
            return val
        missing.append(var)
        return match.group(0)
    return re.sub(r"\$\{([A-Za-z_][A-Za-z0-9_]*)\}", repl, text)

def read_json(path):
    if not path.is_file():
        return {}
    raw = path.read_text(encoding="utf-8").strip()
    return json.loads(raw) if raw else {}

def write_json(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")

registry = read_json(registry_path).get("mcpServers", {})

ag_path = home_dir / ".gemini/config/mcp_config.json"
cc_path = home_dir / ".claude.json"
oc_path = home_dir / ".config/opencode/opencode.json"

ag_cfg = read_json(ag_path)
ag_cfg.setdefault("mcpServers", {})

cc_cfg = read_json(cc_path)
cc_cfg.setdefault("mcpServers", {})

oc_cfg = read_json(oc_path)
oc_cfg.setdefault("$schema", "https://opencode.ai/config.json")
oc_cfg.setdefault("mcp", {})

for name, spec in registry.items():
    stype = spec.get("type")
    enabled = bool(spec.get("enabledByDefault", False))
    missing = []

    if stype == "http":
        url = resolve_vars(spec.get("url", ""), missing)
        headers = {k: resolve_vars(str(v), missing) for k, v in (spec.get("headers") or {}).items()}

        ag_entry = {"serverUrl": url}
        if headers:
            ag_entry["headers"] = headers
        if not enabled:
            ag_entry["disabled"] = True
        ag_cfg["mcpServers"][name] = ag_entry

        if enabled and not missing:
            cc_entry = {"type": "http", "url": url}
            if headers:
                cc_entry["headers"] = headers
            cc_cfg["mcpServers"][name] = cc_entry
        else:
            cc_cfg["mcpServers"].pop(name, None)

        oc_entry = {"type": "remote", "url": url, "enabled": enabled and not missing}
        if headers:
            oc_entry["headers"] = headers
        oc_cfg["mcp"][name] = oc_entry

    elif stype == "stdio":
        cmd = resolve_vars(str(spec.get("command", "")), missing)
        args = [resolve_vars(str(a), missing) for a in (spec.get("args") or [])]
        env_block = {k: resolve_vars(str(v), missing) for k, v in (spec.get("env") or {}).items()}

        ag_entry = {"command": cmd, "args": args}
        if env_block:
            ag_entry["env"] = env_block
        if not enabled:
            ag_entry["disabled"] = True
        ag_cfg["mcpServers"][name] = ag_entry

        if enabled and not missing:
            cc_entry = {"type": "stdio", "command": cmd, "args": args}
            if env_block:
                cc_entry["env"] = env_block
            cc_cfg["mcpServers"][name] = cc_entry
        else:
            cc_cfg["mcpServers"].pop(name, None)

        oc_entry = {"type": "local", "command": [cmd] + args, "enabled": enabled and not missing}
        if env_block:
            oc_entry["environment"] = env_block
        oc_cfg["mcp"][name] = oc_entry

    state = "DISABLED" if not enabled else (f"MISSING_ENV ({', '.join(missing)})" if missing else "ENABLED")
    print(f" - {name:<12} | {stype:<5} | {state}")

write_json(ag_path, ag_cfg)
write_json(cc_path, cc_cfg)
write_json(oc_path, oc_cfg)
print(f"\nSynced configs:\n - Antigravity : {ag_path}\n - Claude Code : {cc_path}\n - OpenCode    : {oc_path}\n")
PYEOF
else
  echo "Warning: python3 not found; skipping MCP config compilation." >&2
fi
