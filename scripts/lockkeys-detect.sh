#!/usr/bin/env bash
#===============================================================================
# lockkeys-detect.sh — Lock key detection using sysfs
#
# Reads lock key states directly from /sys/class/leds/ and outputs simple key:state pairs.
# Updates state file for tmux reader.
#
# Usage:
# 1. Bind this script to lock keys in Hyprland config
# 2. Use lockkeys-tmux.sh in tmux status line
#===============================================================================

# Find LED devices for lock keys
CAPS_LED=$(find /sys/class/leds -name "*capslock*" 2>/dev/null | head -1)
NUM_LED=$(find /sys/class/leds -name "*numlock*" 2>/dev/null | head -1)
SCROLL_LED=$(find /sys/class/leds -name "*scrolllock*" 2>/dev/null | head -1)

# Read states from sysfs (1 = on, 0 = off)
CAPS_STATE="off"
NUM_STATE="off"
SCROLL_STATE="off"

if [[ -f "$CAPS_LED/brightness" ]]; then
	CAPS_STATE=$([[ $(cat "$CAPS_LED/brightness") -eq 1 ]] && echo "on" || echo "off")
fi

if [[ -f "$NUM_LED/brightness" ]]; then
	NUM_STATE=$([[ $(cat "$NUM_LED/brightness") -eq 1 ]] && echo "on" || echo "off")
fi

if [[ -f "$SCROLL_LED/brightness" ]]; then
	SCROLL_STATE=$([[ $(cat "$SCROLL_LED/brightness") -eq 1 ]] && echo "on" || echo "off")
fi

# State file for tmux to read (simple key:state format, in /tmp for auto-cleanup)
STATE_FILE="/tmp/lockkeys-$USER.state"

# Write simple key:state pairs to state file
{
	echo "caps:$CAPS_STATE"
	echo "num:$NUM_STATE"
	echo "scroll:$SCROLL_STATE"
} >"$STATE_FILE"

# Verify state file was written correctly
if [[ ! -s "$STATE_FILE" ]]; then
	echo "Error: Failed to write state file" >&2
	exit 1
fi

# Output simple key:state list for direct use
printf "caps:%s\nnum:%s\nscroll:%s\n" "$CAPS_STATE" "$NUM_STATE" "$SCROLL_STATE"
