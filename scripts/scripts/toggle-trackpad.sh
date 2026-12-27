#!/bin/bash

# Target device confirmed from your hardware list
DEVICE="elan0712:00-04f3:30fd-touchpad"
STATE_FILE="/tmp/touchpad_state"

# If the state file doesn't exist, assume it's currently enabled
if [ ! -f "$STATE_FILE" ]; then
    echo "enabled" > "$STATE_FILE"
fi

CURRENT=$(cat "$STATE_FILE")

if [ "$CURRENT" = "enabled" ]; then
    NEXT="disabled"
    ENABLED="false"
else
    NEXT="enabled"
    ENABLED="true"
fi

# Hyprland 0.57+ uses Lua config; hyprctl keyword is gone and silently returns
# "unknown request" (exit 0). Runtime device changes must go through hl.device().
RESULT=$(hyprctl eval "hl.device({ name = '$DEVICE', enabled = $ENABLED })" 2>&1)

if [ "$RESULT" = "ok" ]; then
    echo "$NEXT" > "$STATE_FILE"
    if [ "$NEXT" = "enabled" ]; then
        notify-send "Trackpad" "Enabled" -i input-touchpad-symbolic
    else
        notify-send "Trackpad" "Disabled" -i input-touchpad-symbolic
    fi
else
    notify-send -u critical "Trackpad" "Toggle failed: $RESULT"
    exit 1
fi