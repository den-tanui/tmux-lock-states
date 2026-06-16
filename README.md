# tmux-lock-states

A TPM-compatible tmux plugin for displaying lock key states (Caps Lock, Num Lock, Scroll Lock) in your tmux status line.

## Features

- **Event-based detection** using sysfs
- **Flexible display** with multiple output modes
- **Individual lock selection** via tmux options
- **Auto-detection fallback** when state file missing
- **State file in /tmp** for automatic cleanup

## Installation

### Using TPM

Add to your `.tmux.conf`:

```tmux
set -g @plugin 'yourusername/tmux-lock-states'
```

Then press `Prefix + I` to install.

### Manual Installation

```bash
git clone https://github.com/yourusername/tmux-lock-states ~/.tmux/plugins/tmux-lock-states
```

Add to your `.tmux.conf`:

```tmux
source-file ~/.tmux/plugins/tmux-lock-states/lock-states.tmux
```

## Usage

### Basic Setup

```tmux
# Set which locks to display (comma-separated)
set -g @lock-keys_keys "caps,num,scroll"

# Set output mode ("all" or "simple")
set -g @lock-keys_output "all"

# Add to status line
set -g status-right "... #lock_states ..."
```

### Advanced Configuration

**Select specific locks:**
```tmux
set -g @lock-keys_keys "caps,num"  # Only show Caps and Num Lock
```

**Simple mode (only ON locks):**
```tmux
set -g @lock-keys_output "simple"
```

**Command line flags:**
```bash
# Show only Num Lock
~/.tmux/plugins/tmux-lock-states/lock-states.tmux --num

# Show only ON locks
~/.tmux/plugins/tmux-lock-states/lock-states.tmux --simple
```

## Configuration Options

| Option | Values | Default | Description |
|--------|--------|---------|-------------|
| `@lock-keys_keys` | `caps,num,scroll` | `caps,num,scroll` | Which locks to display |
| `@lock-keys_output` | `all`, `simple` | `all` | Output mode |

## Files

- `lock-states.tmux` - Main plugin entry point
- `scripts/lockkeys-detect.sh` - Detection script
- `scripts/lockkeys-tmux.sh` - TMUX display script
- `scripts/lockkeys-tmux-enhanced.sh` - Enhanced display with flags
- `scripts/variables.sh` - Default variables
- `scripts/helpers.sh` - Helper functions

## Development

### Testing

```bash
# Run tests
./tests/run_tests.sh
```

### Structure

```
tmux-lock-states/
├── lock-states.tmux          # Main entry (executable)
├── scripts/
│   ├── lockkeys-detect.sh   # Detection
│   ├── lockkeys-tmux.sh      # Basic display
│   ├── lockkeys-tmux-enhanced.sh # Enhanced display
│   ├── variables.sh         # Defaults
│   └── helpers.sh           # Helpers
├── tests/
│   └── run_tests.sh         # Test runner
├── README.md                # This file
└── LICENSE                   # License
```

## License

MIT

## Contributing

Pull requests welcome!

## Credits

Inspired by existing tmux plugins and best practices.
