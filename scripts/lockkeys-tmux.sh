#!/usr/bin/env bash
#===============================================================================
# lockkeys-tmux-enhanced.sh — Enhanced lock key display for tmux
#
# Advanced version with individual lock key selection via flags and tmux options.
#
# Usage in tmux.conf:
#   set -g @lock-keys_keys "caps,num,scroll"  # Comma-separated list
#   set -g @lock-keys_output "all"          # or "simple" (only show ON locks)
#   set -g status-right "... #(~/.tmux/scripts/lockkeys-tmux-enhanced.sh) ..."
#
# Command line flags:
#   --caps: Show only Caps Lock
#   --num: Show only Num Lock
#   --scroll: Show only Scroll Lock
#   --all: Show all locks (default)
#   --simple: Only show locks that are ON
#
# TMUX options:
#   @lock-keys_keys: "caps,num,scroll" (comma-separated, overrides flags)
#   @lock-keys_output: "all" or "simple" (default: all)
#
# Output format:
#   CAPS-LOCK:#[fg=color]state NUM-LOCK:#[fg=color]state SCROLL-LOCK:#[fg=color]state
#   (or only selected locks based on flags/options)
#
# Colors:
#   CAPS-LOCK: #f7768e (pink)
#   NUM-LOCK: #7aa2f7 (blue)
#   SCROLL-LOCK: #a6e3a1 (green)
#   OFF states: #f7768e (pink/red)
#===============================================================================

STATE_FILE="/tmp/lockkeys-$USER.state"

# Default states
CAPS_STATE="off"
NUM_STATE="off"
SCROLL_STATE="off"

# Read state file if it exists
if [[ -f "$STATE_FILE" ]]; then
	while IFS=":" read -r key state; do
		case "$key" in
		"caps") CAPS_STATE="$state" ;;
		"num") NUM_STATE="$state" ;;
		"scroll") SCROLL_STATE="$state" ;;
		esac
	done <"$STATE_FILE"
fi

# Default: Show all locks
SHOW_CAPS=true
SHOW_NUM=true
SHOW_SCROLL=true
SHOW_ONLY=false

# Parse command line arguments
while [[ $# -gt 0 ]]; do
	case "$1" in
	--caps)
		SHOW_CAPS=true
		SHOW_NUM=false
		SHOW_SCROLL=false
		SHOW_ONLY=false
		;;
	--num)
		SHOW_CAPS=false
		SHOW_NUM=true
		SHOW_SCROLL=false
		SHOW_ONLY=false
		;;
	--scroll)
		SHOW_CAPS=false
		SHOW_NUM=false
		SHOW_SCROLL=true
		SHOW_ONLY=false
		;;
	--all)
		SHOW_CAPS=true
		SHOW_NUM=true
		SHOW_SCROLL=true
		SHOW_ONLY=false
		;;
	--simple)
		SHOW_ONLY=true
		;;
	*)
		echo "Unknown flag: $1" >&2
		exit 1
		;;
	esac
	shift
done

# Check tmux option for key selection (overrides command line flags)
KEYS_OPTION=$(tmux show-options -gv @lock-keys_keys 2>/dev/null | cut -d' ' -f2)
if [[ -n "$KEYS_OPTION" ]]; then
	# Reset all to false
	SHOW_CAPS=false
	SHOW_NUM=false
	SHOW_SCROLL=false

	# Parse comma-separated list
	IFS=',' read -ra KEYS <<<"$KEYS_OPTION"
	for key in "${KEYS[@]}"; do
		case "$(echo "$key" | tr '[:upper:]' '[:lower:]' | tr -d '[:space:]')" in
		caps | capslock | caps-lock)
			SHOW_CAPS=true
			;;
		num | numlock | num-lock)
			SHOW_NUM=true
			;;
		scroll | scrolllock | scroll-lock)
			SHOW_SCROLL=true
			;;
		esac
	done
fi

# Check if simple flag was set (show only ON locks)
if [[ "$SHOW_ONLY" == true ]]; then
	SIMPLE_OUTPUT=""
	[[ "$CAPS_STATE" == "on" && "$SHOW_CAPS" == true ]] && SIMPLE_OUTPUT+="CAPS-LOCK:#[fg=#f7768e]on "
	[[ "$NUM_STATE" == "on" && "$SHOW_NUM" == true ]] && SIMPLE_OUTPUT+="NUM-LOCK:#[fg=#7aa2f7]on "
	[[ "$SCROLL_STATE" == "on" && "$SHOW_SCROLL" == true ]] && SIMPLE_OUTPUT+="SCROLL-LOCK:#[fg=#a6e3a1]on "
	echo "${SIMPLE_OUTPUT% }" # Trim trailing space
	exit 0
fi

# Default mode: Show selected locks with colored states
STATUS=""

# CAPS-LOCK: pink for on, pink/red for off
if [[ "$SHOW_CAPS" == true ]]; then
	if [[ "$CAPS_STATE" == "on" ]]; then
		STATUS+="CAPS-LOCK:#[fg=#f7768e]on "
	else
		STATUS+="CAPS-LOCK:#[fg=#f7768e]off "
	fi
fi

# NUM-LOCK: blue for on, pink/red for off
if [[ "$SHOW_NUM" == true ]]; then
	if [[ "$NUM_STATE" == "on" ]]; then
		STATUS+="NUM-LOCK:#[fg=#7aa2f7]on "
	else
		STATUS+="NUM-LOCK:#[fg=#f7768e]off "
	fi
fi

# SCROLL-LOCK: green for on, pink/red for off
if [[ "$SHOW_SCROLL" == true ]]; then
	if [[ "$SCROLL_STATE" == "on" ]]; then
		STATUS+="SCROLL-LOCK:#[fg=#a6e3a1]on "
	else
		STATUS+="SCROLL-LOCK:#[fg=#f7768e]off "
	fi
fi

# Output formatted status (trim trailing space)
echo "${STATUS% }"
