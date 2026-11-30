#!/usr/bin/env bash
set -euo pipefail

YEAR=2026
SESSION="${AOC_SESSION:-}"
[[ -z "$SESSION" && -f .session ]] && SESSION="$(tr -d '[:space:]' < .session)"

if [[ -z "$SESSION" ]]; then
  echo "Put your session token in .session or set AOC_SESSION" >&2
  exit 1
fi

if [[ $# -eq 0 ]]; then
  echo "Usage: $0 <day> [day ...]" >&2
  exit 1
fi

for arg in "$@"; do
  day=$((10#$arg))
  out=$(printf "%02d.txt" "$day")
  curl -fsSL \
    -b "session=${SESSION}" \
    -A "personal-aoc-script/1.0" \
    "https://adventofcode.com/${YEAR}/day/${day}/input" \
    -o "$out"
  echo "Saved $out"
done
