#!/usr/bin/env bash
# Copy the shared skills from a Linko checkout into claude/skills.
# Usage: scripts/sync-from-linko.sh /path/to/linko-checkout
set -euo pipefail
src="${1:?usage: $0 /path/to/linko-checkout}/services/mcp/linko_chatgpt_app/plugin/skills"
dest="$(cd "$(dirname "$0")/.." && pwd)/claude/skills"
[ -d "$src" ] || { echo "not found: $src" >&2; exit 1; }
rm -rf "$dest"
cp -R "$src" "$dest"
echo "Synced skills from $src"
