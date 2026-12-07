#!/usr/bin/env bash
# Mirror the canonical skill (ui-ux-nova/) into the bundled agent folders.
# Usage: ./scripts/sync.sh           copy source into bundled folders
#        ./scripts/sync.sh --check   exit 1 if any bundled copy differs from the source
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE="$ROOT/ui-ux-nova"
TARGETS=(
  "$ROOT/.claude/skills/ui-ux-nova"
  "$ROOT/.agents/skills/ui-ux-nova"
)

if [[ ! -f "$SOURCE/SKILL.md" ]]; then
  echo "Canonical source not found: $SOURCE/SKILL.md" >&2
  exit 1
fi

if [[ "${1:-}" == "--check" ]]; then
  drift=0
  for target in "${TARGETS[@]}"; do
    if ! diff -r "$SOURCE" "$target" >/dev/null 2>&1; then
      echo "DRIFT: $target"
      diff -rq "$SOURCE" "$target" || true
      drift=1
    fi
  done
  if [[ $drift -ne 0 ]]; then
    echo "Bundled copies are out of sync. Run ./scripts/sync.sh"
    exit 1
  fi
  echo "All bundled copies are in sync."
  exit 0
fi

for target in "${TARGETS[@]}"; do
  rm -rf "$target"
  mkdir -p "$target"
  cp -R "$SOURCE/." "$target/"
  echo "Synced: $target"
done
