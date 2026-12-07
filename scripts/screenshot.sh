#!/usr/bin/env bash
# Screenshot with grim; replaces flameshot in the Sway session.
set -euo pipefail

dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"
file="$dir/screenshot-$(date +%Y%m%d-%H%M%S).png"

grim "$file"
notify-send -a "Screenshot" "Saved" "$file"
