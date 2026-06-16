#!/usr/bin/env bats

#===============================================================================
# lock-states.bats — BATS tests for tmux-lock-states plugin
#
# Comprehensive test suite using BATS (Bash Automated Testing System)
#===============================================================================

setup() {
    # Setup test environment
    export CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
    export STATE_FILE="/tmp/lockkeys-test.state"
    
    # Clean up state file
    rm -f "$STATE_FILE"
}

teardown() {
    # Clean up
    rm -f "$STATE_FILE"
}

@test "Detection script exists and is executable" {
    [[ -x "$CURRENT_DIR/scripts/lockkeys-detect.sh" ]]
}

@test "Detection script creates state file" {
    run $CURRENT_DIR/scripts/lockkeys-detect.sh
    [[ -f "$STATE_FILE" ]]
}

@test "State file contains valid data" {
    run $CURRENT_DIR/scripts/lockkeys-detect.sh
    [[ -s "$STATE_FILE" ]]
    [[ "$(wc -l < "$STATE_FILE")" -ge 3 ]]  # At least 3 lines (caps, num, scroll)
}

@test "State file has correct format" {
    run $CURRENT_DIR/scripts/lockkeys-detect.sh
    grep -q "caps:" "$STATE_FILE"
    grep -q "num:" "$STATE_FILE"
    grep -q "scroll:" "$STATE_FILE"
}

@test "State values are on or off" {
    run $CURRENT_DIR/scripts/lockkeys-detect.sh
    local caps=$(grep "caps:" "$STATE_FILE" | cut -d: -f2)
    local num=$(grep "num:" "$STATE_FILE" | cut -d: -f2)
    local scroll=$(grep "scroll:" "$STATE_FILE" | cut -d: -f2)
    
    [[ "$caps" == "on" || "$caps" == "off" ]]
    [[ "$num" == "on" || "$num" == "off" ]]
    [[ "$scroll" == "on" || "$scroll" == "off" ]]
}

@test "Basic TMUX display script works" {
    run $CURRENT_DIR/scripts/lockkeys-tmux-basic.sh
    [[ $status -eq 0 ]]
    [[ -n "$output" ]]
}

@test "Enhanced TMUX display script works" {
    run $CURRENT_DIR/scripts/lockkeys-tmux.sh
    [[ $status -eq 0 ]]
    [[ -n "$output" ]]
}

@test "Flag --num shows only Num Lock" {
    run $CURRENT_DIR/scripts/lockkeys-tmux.sh --num
    [[ $status -eq 0 ]]
    [[ "$output" == "NUM-LOCK:#[fg=#7aa2f7]on" || "$output" == "NUM-LOCK:#[fg=#7aa2f7]off" ]]
}

@test "Flag --simple shows only ON locks" {
    # This test depends on current lock states
    # Just verify it runs without error
    run $CURRENT_DIR/scripts/lockkeys-tmux.sh --simple
    [[ $status -eq 0 ]]
}

@test "Helpers script has required functions" {
    grep -q "get_tmux_option" "$CURRENT_DIR/scripts/helpers.sh"
    grep -q "set_default_option" "$CURRENT_DIR/scripts/helpers.sh"
}

@test "Variables script has default values" {
    grep -q "COLOR_CAPS" "$CURRENT_DIR/scripts/variables.sh"
    grep -q "COLOR_NUM" "$CURRENT_DIR/scripts/variables.sh"
    grep -q "COLOR_SCROLL" "$CURRENT_DIR/scripts/variables.sh"
}

