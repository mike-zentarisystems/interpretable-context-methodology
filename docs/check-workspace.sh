#!/usr/bin/env bash
# Structural checks and pipeline status for one ICM workspace.
# Usage: bash check-workspace.sh path/to/workspace
# Reads files only. Needs bash, awk, grep, sed and find.
# It checks shape, not writing quality. Rules come from _core/CONVENTIONS.md.
set -u

ws="${1:-.}"
fails=0
pass() { printf 'PASS  %s\n' "$1"; }
fail() { printf 'FAIL  %s\n' "$1"; fails=$((fails + 1)); }

# Prints the first `path` in column 2 of each row of a contract's Inputs table.
input_paths() {
  awk '/^## /{on=($0=="## Inputs")} on && /^\|/' "$1" |
    awk -F'|' '{print $3}' | sed -n 's/^[^`]*`\([^`]*\)`.*/\1/p'
}

[ -d "$ws/stages" ] || { echo "No stages/ folder in $ws"; exit 2; }

for f in CLAUDE.md CONTEXT.md; do
  if [ -f "$ws/$f" ]; then pass "$f exists"; else fail "$f is missing"; fi
done

status=""
for stage in "$ws"/stages/*/; do
  stage="${stage%/}"
  name="$(basename "$stage")"
  contract="$stage/CONTEXT.md"

  if printf '%s' "$name" | grep -Eq '^[0-9]{2}-[a-z0-9-]+$'; then
    pass "$name: folder name"
  else
    fail "$name: folder name should look like 01-lowercase-name"
  fi

  if [ -f "$contract" ]; then
    missing=""
    for part in Inputs Process Outputs; do
      grep -q "^## $part" "$contract" || missing="$missing $part"
    done
    if [ -z "$missing" ]; then pass "$name: contract has Inputs, Process, Outputs"
    else fail "$name: contract is missing$missing"; fi

    lines=$(wc -l < "$contract" | tr -d ' ')
    if [ "$lines" -le 80 ]; then pass "$name: contract is $lines lines (limit 80)"
    else fail "$name: contract is $lines lines (limit 80)"; fi

    # Files made during a run (output/ or [slug] paths) may not exist yet.
    broken=""
    while IFS= read -r p; do
      case "$p" in ''|*'['*|*output/*|/*) continue ;; esac
      [ -e "$stage/$p" ] || broken="$broken $p"
    done <<EOF
$(input_paths "$contract")
EOF
    if [ -z "$broken" ]; then pass "$name: input files exist"
    else fail "$name: input files not found:$broken"; fi
  else
    fail "$name: CONTEXT.md is missing"
  fi

  if [ -d "$stage/output" ]; then
    made=$(find "$stage/output" -type f ! -name .gitkeep | wc -l | tr -d ' ')
    if [ "$made" -gt 0 ]; then state="COMPLETE ($made files)"; else state="PENDING"; fi
  else
    fail "$name: output/ is missing"; state="NO OUTPUT FOLDER"
  fi
  status="$status  $name  $state
"
done

# {{PLACEHOLDER}} text that setup still has to fill in.
blanks=$(grep -rlE '\{\{[?/]?[A-Z0-9_]+\}\}' "$ws" --include='*.md' 2>/dev/null |
  grep -v '/setup/' | wc -l | tr -d ' ')

printf '\nPipeline status\n%s' "$status"
printf '\nFiles with unfilled {{PLACEHOLDERS}}: %s\n' "$blanks"
printf 'Failed checks: %s\n' "$fails"
[ "$fails" -eq 0 ]
