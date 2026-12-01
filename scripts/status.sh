#!/usr/bin/env bash
# status.sh: compares the main repos in an agent-workspace with its repo map.
#
#   status.sh [root]          full report (used by /agent-workspace:sync)
#   status.sh --hook          one line for the SessionStart hook, or nothing
#
# A repo counts as mapped when its name appears in backticks in
# .claude/context/repos.md, so both sections and tables work. Without [root],
# the root is the nearest folder above the current directory with
# .claude/agent-workspace.json. Works with the bash 3.2 that ships with macOS.

set -euo pipefail

hook=0
if [ "${1:-}" = "--hook" ]; then hook=1; shift; fi

find_root() {
  local d p
  d=$(pwd -P)
  while :; do
    if [ -f "$d/.claude/agent-workspace.json" ]; then printf '%s\n' "$d"; return 0; fi
    p=$(dirname "$d")
    # Stop at the top: "/" on Unix, or a drive root such as "C:" on Windows,
    # where dirname may never reach "/".
    [ "$p" = "$d" ] && break
    d=$p
  done
  return 1
}

if [ -n "${1:-}" ]; then
  ROOT=$(cd "$1" && pwd -P)
elif ! ROOT=$(find_root); then
  [ $hook -eq 1 ] && exit 0
  printf 'status.sh: not inside an agent-workspace\n' >&2; exit 1
fi

MAP="$ROOT/.claude/context/repos.md"
new="" missing="" mapped=""

for d in "$ROOT"/*/; do
  d="${d%/}"
  [ -d "$d/.git" ] || continue
  r=$(basename "$d")
  if [ -f "$MAP" ] && grep -qF "\`$r\`" "$MAP"; then mapped="$mapped $r"; else new="$new $r"; fi
done

# Names in the map that look like repos (first backticked word of a "## `x`"
# heading or of a table row) but have no clone anymore. HTML comments (the
# template's examples) are skipped.
if [ -f "$MAP" ]; then
  for r in $(sed 's/<!--.*-->//g' "$MAP" | sed '/<!--/,/-->/d' | sed -n -e 's/^## `\([^`/ <>]*\)`.*/\1/p' -e 's/^| `\([^`/ <>]*\)` |.*/\1/p' | sort -u); do
    [ -d "$ROOT/$r/.git" ] || missing="$missing $r"
  done
fi

if [ $hook -eq 1 ]; then
  [ -z "$new$missing" ] && exit 0
  msg="agent-workspace:"
  [ -n "$new" ] && msg="$msg repos not in .claude/context/repos.md:$new."
  [ -n "$missing" ] && msg="$msg In the map but not cloned:$missing."
  printf '%s Mention it to the user once and offer /agent-workspace:sync; don'"'"'t run it unasked.\n' "$msg"
  exit 0
fi

printf 'root: %s\n' "$ROOT"
[ -f "$MAP" ] || printf 'no repo map yet (.claude/context/repos.md); run /agent-workspace:init\n'
printf 'new (cloned, not in the map):%s\n' "${new:- none}"
printf 'missing (in the map, not cloned):%s\n' "${missing:- none}"
printf 'mapped:%s\n' "${mapped:- none}"
