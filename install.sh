#!/bin/sh
# Link zstack skills into a shared skills folder for harnesses without a plugin
# system (Gemini CLI, skills-only Codex, and others that read ~/.agents/skills).
# Usage: ./install.sh [target-dir]   (default: ~/.agents/skills)
# Rerun after git pull to pick up new skills.
set -eu
src=$(cd "$(dirname "$0")" && pwd)/skills
dest=${1:-"$HOME/.agents/skills"}
mkdir -p "$dest"
for s in "$src"/*/; do
  name=$(basename "$s")
  target="$dest/$name"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    echo "skip $name: $target exists and is not a link" >&2
    continue
  fi
  ln -sfn "${s%/}" "$target"
  echo "linked $name -> $target"
done
