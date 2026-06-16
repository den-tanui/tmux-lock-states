#!/usr/bin/env bash

#===============================================================================
# run_tests.sh — Test runner for tmux-lock-states plugin
#
# Basic test suite to verify plugin functionality.
#===============================================================================

echo "Running tmux-lock-states tests..."

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Test 1: Check if main file is executable
echo "Test 1: Main file executable..."
if [[ -x "$CURRENT_DIR/lock-states.tmux" ]]; then
	echo "✓ lock-states.tmux is executable"
else
	echo "✗ lock-states.tmux is not executable"
	exit 1
fi

# Test 2: Check if detection script exists
echo "Test 2: Detection script exists..."
if [[ -f "$CURRENT_DIR/scripts/lockkeys-detect.sh" ]]; then
	echo "✓ lockkeys-detect.sh exists"
else
	echo "✗ lockkeys-detect.sh not found"
	exit 1
fi

# Test 3: Check if detection script is executable
echo "Test 3: Detection script executable..."
if [[ -x "$CURRENT_DIR/scripts/lockkeys-detect.sh" ]]; then
	echo "✓ lockkeys-detect.sh is executable"
else
	echo "✗ lockkeys-detect.sh is not executable"
	exit 1
fi

# Test 4: Run detection script
echo "Test 4: Running detection script..."
output=$($CURRENT_DIR/scripts/lockkeys-detect.sh 2>&1)
if [[ $? -eq 0 ]]; then
	echo "✓ Detection script runs successfully"
else
	echo "✗ Detection script failed: $output"
	exit 1
fi

# Test 5: Check state file
echo "Test 5: State file created..."
if [[ -f "/tmp/lockkeys-$USER.state" ]]; then
	echo "✓ State file exists"
else
	echo "✗ State file not created"
	exit 1
fi

# Test 6: Check state file content
echo "Test 6: State file has content..."
content=$(cat "/tmp/lockkeys-$USER.state" 2>/dev/null)
if [[ -n "$content" ]]; then
	echo "✓ State file has content"
else
	echo "✗ State file is empty"
	exit 1
fi

echo ""
echo "All tests passed! ✓"
