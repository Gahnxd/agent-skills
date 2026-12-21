#!/usr/bin/env bash
# Symlink skills into an agent's skills directory.
# Usage: scripts/install.sh <claude|codex|antigravity> [--project DIR] [skill ...]
set -eu
repo="$(cd "$(dirname "$0")/.." && pwd)"
target="${1:-}"; shift || true
project=""
if [ "${1:-}" = "--project" ]; then project="$2"; shift 2; fi

case "$target" in
  claude)      global="$HOME/.claude/skills";               local=".claude/skills" ;;
  codex)       global="$HOME/.codex/skills";                local=".agents/skills" ;;
  antigravity) global="$HOME/.gemini/antigravity/skills";   local=".agent/skills" ;;
  *) echo "usage: $0 <claude|codex|antigravity> [--project DIR] [skill ...]"; exit 1 ;;
esac
dest="$global"; [ -n "$project" ] && dest="$project/$local"
mkdir -p "$dest"

skills=("$@")
[ ${#skills[@]} -eq 0 ] && skills=($(cd "$repo/skills" && ls -d */ | tr -d /))
for s in "${skills[@]}"; do
  ln -sfn "$repo/skills/$s" "$dest/$s" && echo "linked $s -> $dest/$s"
done
