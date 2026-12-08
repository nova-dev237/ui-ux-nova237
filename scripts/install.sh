#!/usr/bin/env bash
# Install the ui-ux-nova skill into a project (or your home directory).
# Usage: ./scripts/install.sh <target-dir> [all|claude|agents|gemini|copilot|cursor ...]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE="$ROOT/ui-ux-nova"
SKILL_FILE="$SOURCE/SKILL.md"

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <target-dir> [all|claude|agents|gemini|copilot|cursor ...]" >&2
  exit 1
fi

TARGET="$1"; shift
[[ -f "$SKILL_FILE" ]] || { echo "Canonical source not found: $SKILL_FILE" >&2; exit 1; }
[[ -d "$TARGET" ]] || { echo "Target directory does not exist: $TARGET" >&2; exit 1; }
TARGET="$(cd "$TARGET" && pwd)"

AGENTS=("$@")
if [[ ${#AGENTS[@]} -eq 0 || " ${AGENTS[*]} " == *" all "* ]]; then
  AGENTS=(claude agents gemini copilot cursor)
fi

copy_skill() {
  local dest="$1"
  rm -rf "$dest"
  mkdir -p "$dest"
  cp -R "$SOURCE/." "$dest/"
}

for name in "${AGENTS[@]}"; do
  case "$name" in
    claude)  dest="$TARGET/.claude/skills/ui-ux-nova" ;;
    agents)  dest="$TARGET/.agents/skills/ui-ux-nova" ;;
    gemini)  dest="$TARGET/.gemini/skills/ui-ux-nova" ;;
    copilot) dest="$TARGET/.github/skills/ui-ux-nova" ;;
    cursor)
      rules="$TARGET/.cursor/rules"
      rm -rf "$rules/ui-ux-nova"
      mkdir -p "$rules/ui-ux-nova"
      cp -R "$SOURCE/references" "$SOURCE/scripts" "$rules/ui-ux-nova/"
      description="$(awk '/^---/{n++; next} n==1 && /^description:/{sub(/^description:[ ]*/, ""); print; exit}' "$SKILL_FILE")"
      {
        printf -- '---\ndescription: %s\nglobs:\nalwaysApply: false\n---\n' "$description"
        awk '/^---/{n++; if (n<=2) next} n>=2' "$SKILL_FILE" \
          | sed -e 's#`references/#`.cursor/rules/ui-ux-nova/references/#g' \
                -e 's#`scripts/#`.cursor/rules/ui-ux-nova/scripts/#g'
      } > "$rules/ui-ux-nova.mdc"
      echo "Installed for cursor: $rules/ui-ux-nova.mdc"
      continue
      ;;
    *) echo "Unknown agent: $name (use all, claude, agents, gemini, copilot, cursor)" >&2; exit 1 ;;
  esac
  copy_skill "$dest"
  echo "Installed for $name: $dest"
done
