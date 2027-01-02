#!/usr/bin/env bash
# Link every own skill in skills/ into agent skill directories that
# already exist. Link/copy only: no network calls, no third-party
# skill installation.
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# Resolve the repository root whether run as scripts/install.sh or copied to root.
if [ -d "$SCRIPT_DIR/skills" ]; then SRC="$SCRIPT_DIR"; else SRC="$(cd "$SCRIPT_DIR/.." && pwd)"; fi
# Own skills shipped in this package (each with a SKILL.md).
SKILLS=()
for d in "$SRC"/skills/*/; do
  [ -f "$d/SKILL.md" ] && SKILLS+=("$(basename "$d")")
done
if [ "${#SKILLS[@]}" -eq 0 ]; then
  echo "error: no skills/*/SKILL.md found under $SRC" >&2; exit 1
fi
link_into() {
  local dest_dir="$1" name target
  mkdir -p "$dest_dir"
  for name in "${SKILLS[@]}"; do
    target="$dest_dir/$name"
    if [ -d "$target" ] && [ ! -L "$target" ]; then
      echo "skip (real directory exists, not overwritten): $target" >&2
      continue
    fi
    ln -sfn "$SRC/skills/$name" "$target"
    echo "linked -> $target"
  done
}
found=0
for d in "$HOME/.agents/skills" "$HOME/.claude/skills" "$HOME/.codex/skills" "$HOME/.config/opencode/skills" "$HOME/.gemini/skills" "$HOME/.cursor/skills"; do
  if [ -d "$(dirname "$d")" ]; then
    link_into "$d"; found=1
  fi
done
if [ "$found" = 0 ]; then
  link_into "$HOME/.agents/skills"
fi
echo "Done. Reference index only; your user directs how it is used. Uninstall: delete the skill links above."
