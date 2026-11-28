#!/bin/sh
# SessionStart hook for Claude Code and Codex. Opt-in per project: it injects
# the zstack routing note only when the repo's AGENTS.md (or CLAUDE.md)
# mentions zstack, so unrelated projects see nothing.
set -eu
dir=${CLAUDE_PROJECT_DIR:-$PWD}
root=$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null) || root=$dir
for f in AGENTS.md CLAUDE.md; do
  if [ -f "$root/$f" ] && grep -qi 'zstack' "$root/$f"; then
    cat "$(dirname "$0")/session-start-context.md"
    exit 0
  fi
done
exit 0
