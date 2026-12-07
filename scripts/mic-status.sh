#!/usr/bin/env bash
# mic-status.sh - Check mic source availability, mute, suspended, volume.
# Output: mic X% / mic muted / mic off / no mic

# Find a real input source (exclude .monitor outputs)
source_line=$(pactl list sources short 2>/dev/null | grep -v '\.monitor' | head -n 1)

if [ -z "$source_line" ]; then
    echo "no mic"
    exit 0
fi

# Extract source name
source_name=$(echo "$source_line" | cut -f2)

if [ -z "$source_name" ]; then
    echo "no mic"
    exit 0
fi

# Check if source is suspended (device off / no data)
status=$(echo "$source_line" | awk '{print $NF}')

if [ "$status" = "SUSPENDED" ]; then
    echo "mic off"
    exit 0
fi

# Check mute status
muted=$(pactl get-source-mute "$source_name" 2>/dev/null | awk '{print $2}')

if [ "$muted" = "yes" ]; then
    echo "mic muted"
    exit 0
fi

# Check volume
volume=$(pactl get-source-volume "$source_name" 2>/dev/null | grep -oP '\d+%' | head -n1 | tr -d '%')

if [ -z "$volume" ]; then
    echo "mic off"
    exit 0
fi

echo "mic ${volume}%"
