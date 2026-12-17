#!/usr/bin/env bash
# Builds one upload-ready zip per skill of a plugin, for apps that take a
# skill as an uploaded file (ChatGPT's skill upload, Claude's "Upload skill").
# Each zip holds a single <skill>/ folder with that skill's files, so it
# contains exactly one SKILL.md. The SKILL.md files stay the only source;
# the zips are generated and never committed.
#
# .github/workflows/skill-zips.yml runs this on merge to main and attaches the
# zips to the rolling "solo-workflows" release.
#
# Usage: build-skill-zips.sh <plugin> [out-dir]   (default out-dir: dist)
set -euo pipefail
plugin=${1:?usage: build-skill-zips.sh <plugin> [out-dir]}
out=${2:-dist}
src="plugins/$plugin/skills"
[ -d "$src" ] || { echo "ERROR: no skills at $src" >&2; exit 2; }

mkdir -p "$out"
out=$(cd "$out" && pwd)
count=0
for dir in "$src"/*/; do
  skill=$(basename "$dir")
  [ -f "$dir/SKILL.md" ] || { echo "ERROR: $dir has no SKILL.md" >&2; exit 1; }
  zip_path="$out/$plugin-$skill.zip"
  rm -f "$zip_path"
  # -X drops extra file attributes, so the same files always zip the same.
  (cd "$src" && zip -qrX "$zip_path" "$skill")
  echo "built $zip_path"
  count=$((count + 1))
done
[ "$count" -gt 0 ] || { echo "ERROR: no skills found under $src" >&2; exit 1; }
