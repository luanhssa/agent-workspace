#!/usr/bin/env bash
# init.sh: lays out an agent-workspace in <root>. Called by /agent-workspace:init.
#
#   init.sh <root>
#
# Creates the folders and the marker file, and copies the templates. Never
# overwrites a file that already exists: it reports it as "kept" instead.
# Safe to run again. Works with the bash 3.2 that ships with macOS.

set -euo pipefail

[ $# -eq 1 ] || { printf 'usage: init.sh <root>\n' >&2; exit 1; }
HERE=$(cd "$(dirname "$0")/.." && pwd -P)
mkdir -p "$1"
ROOT=$(cd "$1" && pwd -P)

created() { printf 'created  %s\n' "$1"; }
kept()    { printf 'kept     %s\n' "$1"; }

for d in _worktrees _drafts _lab _external _mocks .claude/context .claude/rules .claude/wt-hooks .claude/wt-checks .agents; do
  if [ -d "$ROOT/$d" ]; then kept "$d/"; else mkdir -p "$ROOT/$d"; created "$d/"; fi
done

marker=".claude/agent-workspace.json"
if [ -e "$ROOT/$marker" ]; then
  kept "$marker"
else
  printf '{\n  "version": 1\n}\n' > "$ROOT/$marker"
  created "$marker"
fi

# Templates mirror the workspace layout; dotfiles (.claude/...) included.
(cd "$HERE/templates" && find . -type f ! -name .DS_Store | sed 's|^\./||' | sort) | while IFS= read -r f; do
  if [ -e "$ROOT/$f" ]; then
    kept "$f"
  else
    mkdir -p "$(dirname "$ROOT/$f")"
    cp "$HERE/templates/$f" "$ROOT/$f"
    created "$f"
  fi
done

# Cross-agent compatibility: expose CLAUDE.md as AGENTS.md and .claude/rules under .agents/rules.
if [ -e "$ROOT/AGENTS.md" ] || [ -L "$ROOT/AGENTS.md" ]; then
  kept "AGENTS.md"
elif [ -e "$ROOT/CLAUDE.md" ]; then
  ln -s "CLAUDE.md" "$ROOT/AGENTS.md"
  created "AGENTS.md -> CLAUDE.md"
fi

if [ -e "$ROOT/.agents/rules" ] || [ -L "$ROOT/.agents/rules" ]; then
  kept ".agents/rules"
else
  ln -s "../.claude/rules" "$ROOT/.agents/rules"
  created ".agents/rules -> ../.claude/rules"
fi

printf '\nworkspace root: %s\n' "$ROOT"
printf 'main repos found:\n'
found=0
for d in "$ROOT"/*/; do
  d="${d%/}"
  if [ -d "$d/.git" ]; then printf '  %s\n' "$(basename "$d")"; found=1; fi
done
[ $found -eq 1 ] || printf '  (none yet)\n'
