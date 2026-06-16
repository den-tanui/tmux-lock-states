#!/usr/bin/env bash

#===============================================================================
# helpers.sh — Helper functions for tmux-lock-states plugin
#
# Common functions for option handling, path resolution, etc.
#===============================================================================

# Get tmux option with default fallback
get_tmux_option() {
	local option="$1"
	local default="$2"
	local value

	# Check if option exists then get value
	value="$(tmux show-options -gq "$option" 2>/dev/null && tmux show-option -gqv "$option" || echo "$default")"

	# Handle null value
	if [[ "$value" == 'null' ]]; then
		echo ""
		return
	fi

	echo "$value"
}

# Set default option if not already set
set_default_option() {
	local option="$1"
	local default="$2"
	local current

	current="$(get_tmux_option "$option" "")"
	if [[ -z "$current" ]]; then
		tmux set-option -g "$option" "$default" 2>/dev/null
	fi
}

# Check if command exists
command_exists() {
	command -v "$1" &>/dev/null
}

# Get current directory safely (handles symlinks)
get_current_dir() {
	echo "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
}

# Log message to tmux
log_message() {
	tmux display-message "[lock-states] $1" 2>/dev/null
}

# Log error
log_error() {
	tmux display-message "[lock-states] ERROR: $1" 2>/dev/null
}

# Check if running in tmux
in_tmux() {
	[[ -n "$TMUX" ]]
}

# Get tmux option with color support
get_tmux_color() {
	local option="$1"
	local default="$2"
	local value

	value="$(get_tmux_option "$option" "$default")"

	# Validate color format (fg:#hex or #hex)
	if [[ "$value" =~ ^fg:#[0-9a-fA-F]{6}$ || "$value" =~ ^#[0-9a-fA-F]{6}$ ]]; then
		echo "$value"
	else
		echo "$default"
	fi
}

# Export function for use in other scripts
export -f get_tmux_option
export -f set_default_option
export -f get_tmux_color
export -f command_exists
export -f get_current_dir
export -f log_message
export -f log_error
export -f in_tmux
