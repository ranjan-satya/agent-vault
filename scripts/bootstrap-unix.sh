#!/usr/bin/env bash
set -euo pipefail

# Idempotently links agent-vault/skills to global AI agent skill directories on Linux, WSL2, and macOS.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SOURCE_SKILLS="$REPO_DIR/skills"

if [ ! -d "$SOURCE_SKILLS" ]; then
  echo "Error: Source skills directory not found: $SOURCE_SKILLS" >&2
  exit 1
fi

OS_NAME="$(uname -s)"
IS_WSL="false"
if grep -qiE "microsoft|wsl" /proc/version 2>/dev/null; then
  IS_WSL="true"
fi

TIMESTAMP="$(date +%Y%m%d-%H%M%S)"

TARGETS=(
  "Universal (.agents)|$HOME/.agents/skills"
  "Antigravity (.gemini)|$HOME/.gemini/config/skills"
  "Claude Code (.claude)|$HOME/.claude/skills"
  "OpenCode (.config/opencode)|$HOME/.config/opencode/skills"
)

echo ""
echo "=== Agent Vault Unix Bootstrap ($OS_NAME, WSL=$IS_WSL) ==="
echo "Source: $SOURCE_SKILLS"
echo ""

for entry in "${TARGETS[@]}"; do
  label="${entry%%|*}"
  target="${entry#*|}"
  parent="$(dirname "$target")"
  backup_note="-"
  status=""

  mkdir -p "$parent"

  if [ -L "$target" ]; then
    current="$(readlink "$target" || true)"
    if [ "$current" = "$SOURCE_SKILLS" ]; then
      status="OK (Already Linked)"
    else
      ln -sfn "$SOURCE_SKILLS" "$target"
      status="RELINKED"
    fi
  elif [ -e "$target" ]; then
    backup_path="${target}.backup.${TIMESTAMP}"
    mv "$target" "$backup_path"
    backup_note="$backup_path"
    ln -sfn "$SOURCE_SKILLS" "$target"
    status="BACKED_UP_AND_LINKED"
  else
    ln -sfn "$SOURCE_SKILLS" "$target"
    status="LINKED"
  fi

  resolved="$(readlink "$target" || echo "ERROR")"
  printf "%-28s | %-20s | %s -> %s (backup: %s)\n" "$label" "$status" "$target" "$resolved" "$backup_note"
done

echo ""
echo "=== Discovered Global Skills ==="
for skill_dir in "$SOURCE_SKILLS"/*/; do
  if [ -f "${skill_dir}SKILL.md" ]; then
    echo " - $(basename "$skill_dir")"
  fi
done
echo ""
