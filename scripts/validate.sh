#!/usr/bin/env bash
# Validate the canonical skill: frontmatter fields, name/folder match, description
# length, version, and that every referenced file under references/ exists.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_DIR="$ROOT/ui-ux-nova"
SKILL_FILE="$SKILL_DIR/SKILL.md"
errors=0

fail() { echo "ERROR: $*"; errors=$((errors + 1)); }

[[ -f "$SKILL_FILE" ]] || { echo "ERROR: $SKILL_FILE not found"; exit 1; }

[[ "$(head -n 1 "$SKILL_FILE" | tr -d '\r')" == "---" ]] || fail "SKILL.md must start with a '---' frontmatter line"

frontmatter="$(awk '/^---/{n++; next} n==1' "$SKILL_FILE" | tr -d '\r')"

name="$(printf '%s\n' "$frontmatter" | sed -n 's/^name:[ ]*//p' | head -n 1)"
description="$(printf '%s\n' "$frontmatter" | sed -n 's/^description:[ ]*//p' | head -n 1)"
version="$(printf '%s\n' "$frontmatter" | sed -n 's/^[ ]*version:[ ]*"\{0,1\}\([^"]*\)"\{0,1\}$/\1/p' | head -n 1)"

[[ -n "$name" ]] || fail "frontmatter 'name' is missing"
[[ "$name" == "$(basename "$SKILL_DIR")" ]] || fail "name '$name' must match folder '$(basename "$SKILL_DIR")'"
[[ "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || fail "name must be lowercase letters, digits and hyphens"
[[ ${#name} -le 64 ]] || fail "name must be at most 64 characters"

[[ -n "$description" ]] || fail "frontmatter 'description' is missing"
[[ ${#description} -le 1024 ]] || fail "description is ${#description} characters (max 1024)"

[[ -n "$version" ]] || fail "metadata.version is missing"
if [[ -n "$version" ]] && ! grep -q "## \[$version\]" "$ROOT/CHANGELOG.md"; then
  fail "CHANGELOG.md has no entry for version $version"
fi

# Every references/<file>.md mentioned in any skill file must exist.
while IFS= read -r ref; do
  [[ -f "$SKILL_DIR/$ref" ]] || fail "SKILL.md references missing file: $ref"
done < <(grep -oh 'references/[A-Za-z0-9_-]*\.md' "$SKILL_FILE" | sort -u)

# Every scripts/<file> mentioned in the skill or its references must exist.
while IFS= read -r ref; do
  [[ -f "$SKILL_DIR/$ref" ]] || fail "skill mentions missing script: $ref"
done < <(grep -oh 'scripts/[A-Za-z0-9_-]*\.py' "$SKILL_FILE" "$SKILL_DIR"/references/*.md | sort -u)

while IFS= read -r ref; do
  [[ -f "$SKILL_DIR/references/$ref" ]] || fail "a reference file mentions missing file: $ref"
done < <(grep -oh '`[a-z-]*\.md`' "$SKILL_DIR"/references/*.md | tr -d '`' | grep -v '^SKILL\.md$' | sort -u)

lines="$(wc -l < "$SKILL_FILE" | tr -d ' ')"
if [[ "$lines" -gt 500 ]]; then
  fail "SKILL.md has $lines lines; keep it under 500 and move detail to references/"
fi

if [[ $errors -gt 0 ]]; then
  echo "$errors problem(s) found."
  exit 1
fi
echo "Skill is valid: $name v$version ($lines lines)."
