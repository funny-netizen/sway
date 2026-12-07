#!/usr/bin/env bash
# =============================================================================
# Move focused window to next/prev workspace (circular navigation).
# Sway port of ~/.config/i3/scripts/move-window-ws.sh.
# Usage: move-window-ws.sh next|prev
# =============================================================================

set -euo pipefail

DIRECTION="${1:-}"
TOTAL_WS=10

usage() {
    echo "Usage: $0 {next|prev}" >&2
    exit 1
}

case "$DIRECTION" in
    next|prev) ;;
    *) usage ;;
esac

command -v swaymsg >/dev/null 2>&1 || { echo "swaymsg tidak ditemukan" >&2; exit 1; }
command -v jq >/dev/null 2>&1 || { echo "jq tidak ditemukan" >&2; exit 1; }

# Current workspace number. Sway's .num can be empty for names like "1:一",
# so fall back to parsing the numeric prefix.
CURRENT_WS="$(
    swaymsg -t get_workspaces | jq -r '
        [ .[] | select(.focused) | .num ][0] // empty
    '
)"

if [[ ! "${CURRENT_WS}" =~ ^[0-9]+$ ]]; then
    CURRENT_NAME="$(
        swaymsg -t get_workspaces | jq -r '
            [ .[] | select(.focused) | .name ][0] // empty
        '
    )"
    CURRENT_WS="${CURRENT_NAME%%:*}"
fi

if [[ ! "${CURRENT_WS}" =~ ^[0-9]+$ ]]; then
    CURRENT_WS=1
fi

if (( CURRENT_WS < 1 )); then CURRENT_WS=1; fi
if (( CURRENT_WS > TOTAL_WS )); then CURRENT_WS=$TOTAL_WS; fi

# Circular target: next = current % N + 1, prev = (current + N - 2) % N + 1.
if [[ "$DIRECTION" == "next" ]]; then
    TARGET_WS=$(( (CURRENT_WS % TOTAL_WS) + 1 ))
else
    TARGET_WS=$(( ((CURRENT_WS + TOTAL_WS - 2) % TOTAL_WS) + 1 ))
fi

# Last focused `con` in the tree is the leaf window (native Wayland or XWayland).
WINDOW_ID="$(
    swaymsg -t get_tree | jq -r '
        [ .. | objects
          | select(.focused == true and .type == "con")
          | .id
        ][-1] // empty
    '
)"

if [[ -z "${WINDOW_ID}" ]]; then
    echo "No focused window" >&2
    exit 1
fi

KANJI=("" "一" "二" "三" "四" "五" "六" "七" "八" "九" "十")

TARGET_NAME="$(
    swaymsg -t get_workspaces | jq -r --argjson n "$TARGET_WS" '
        [ .[] | select(.num == $n) | .name ][0] // empty
    '
)"

if [[ -z "${TARGET_NAME}" ]]; then
    TARGET_NAME="${TARGET_WS}:${KANJI[$TARGET_WS]}"
fi

echo "Moving window $WINDOW_ID to workspace $TARGET_NAME (from $CURRENT_WS)"

swaymsg -q "[con_id=$WINDOW_ID] move container to workspace \"$TARGET_NAME\""
swaymsg -q "workspace \"$TARGET_NAME\""
