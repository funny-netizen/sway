#!/usr/bin/env bash
# Area screenshot by default; pass "full" for a fullscreen capture.
set -euo pipefail

mode="${1:-area}"
dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"
file="$dir/screenshot-$(date +%Y%m%d-%H%M%S).png"

case "$mode" in
  area)
    geometry=$(slurp) || exit 0
    [[ -n "$geometry" ]] || exit 0
    grim -g "$geometry" "$file"
    ;;
  full)
    grim "$file"
    ;;
  *)
    printf 'Usage: %s [area|full]\n' "$0" >&2
    exit 2
    ;;
esac

notify-send -a "Screenshot" "Saved" "$file"
