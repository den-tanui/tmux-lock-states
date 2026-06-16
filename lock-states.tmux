#!/usr/bin/env bash

#===============================================================================
# lock-states.tmux — Main entry point for tmux-lock-states plugin
#
# TPM-compatible tmux plugin for displaying lock key states.
#===============================================================================

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Source helper functions
if [[ -f "$CURRENT_DIR/scripts/helpers.sh" ]]; then
    source "$CURRENT_DIR/scripts/helpers.sh"
fi



# Ensure detection script is executable
if [[ -f "$CURRENT_DIR/scripts/lockkeys-detect.sh" ]]; then
    chmod +x "$CURRENT_DIR/scripts/lockkeys-detect.sh"
fi

# Set default tmux options if not set
set_default_option "@lock-keys_keys" "caps,num,scroll"
set_default_option "@lock-keys_output" "all"

# Get color options with defaults
set_default_option "@lock-keys-color-caps" "#f7768e"
set_default_option "@lock-keys-color-num" "#7aa2f7"
set_default_option "@lock-keys-color-scroll" "#a6e3a1"
set_default_option "@lock-keys-color-off" "#f7768e"

# The lock states will be available as #lock_states in tmux status line
# Just output the value - tmux will capture it in the status line
echo "#lock_states" >/dev/null
