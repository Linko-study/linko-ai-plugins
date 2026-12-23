#!/usr/bin/env bash
# Copy the shared skills from a Linko checkout into claude/skills.
# Usage: scripts/sync-from-linko.sh /path/to/linko-checkout
set -euo pipefail
src="${1:?usage: $0 /path/to/linko-checkout}/services/mcp/linko_chatgpt_app/plugin/skills"
dest="$(cd "$(dirname "$0")/.." && pwd)/claude/skills"
[ -d "$src" ] || { echo "not found: $src" >&2; exit 1; }
rm -rf "$dest"
cp -R "$src" "$dest"
# Claude's directory refuses an update whose skills hold code blocks or links with a placeholder address.
# The words are the same; only the markers differ from the shared skills.
python3 - "$dest" <<'PY'
import pathlib, sys
d = pathlib.Path(sys.argv[1])
def sub(name, pairs):
    f = d / name / "SKILL.md"
    s = f.read_text()
    for old, new in pairs:
        if old not in s:
            sys.exit(f"{name}: text to replace not found: {old!r}")
        s = s.replace(old, new)
    f.write_text(s)
sub("get-started", [
    ("exactly as it stands between its `~~~` lines: same words, order, bold and bullets, without the `~~~` lines, a code block or a background.",
     "exactly as it stands between its START and END lines: same words, order, bold and bullets, without the START and END lines, a box or a background."),
    ("~~~markdown\n", "START\n\n"),
    ("\n~~~\n", "\n\nEND\n"),
])
sub("recall", [("> - [Note title](Linko link)", "> - The note's title, linked to the note in Linko")])
PY
echo "Synced skills from $src"
