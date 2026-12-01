#!/usr/bin/env bash
# Build a Skill zip with the FOLDER as the first entry.
# Usage: scripts/zip-skill.sh skill-starter
set -euo pipefail

name="${1:?usage: zip-skill.sh <skill-folder-name>}"
src="skills/$name"
out="dist/$name.zip"

[ -f "$src/SKILL.md" ] || { echo "error: $src/SKILL.md not found" >&2; exit 1; }

# The folder name must equal the `name:` field in the frontmatter.
fm_name="$(sed -n 's/^name:[[:space:]]*//p' "$src/SKILL.md" | head -n1 | tr -d '\r')"
if [ "$fm_name" != "$name" ]; then
  echo "error: folder is '$name' but SKILL.md says name: '$fm_name'" >&2
  exit 1
fi

mkdir -p dist
rm -f "$out"
(cd skills && zip -rq "../$out" "$name" -x '*.DS_Store')

first="$(unzip -Z1 "$out" | head -n1)"
case "$first" in
  "$name"/*) echo "ok: $out (first entry: $first)";;
  *) echo "error: first entry is '$first', expected '$name/'" >&2; exit 1;;
esac
