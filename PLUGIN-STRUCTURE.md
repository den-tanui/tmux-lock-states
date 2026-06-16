# tmux-lock-states Plugin Structure

## 📁 Directory Structure

```
tmux-lock-states/
├── lock-states.tmux          # ✓ Main entry point (executable)
├── scripts/
│   ├── lockkeys-detect.sh   # ✓ Detection script (executable)
│   ├── lockkeys-tmux.sh      # ✓ Enhanced display with flags
│   ├── lockkeys-tmux-basic.sh # Basic display (two modes)
│   ├── lockkeys-tmux-variable.sh # TMUX variable integration
│   ├── helpers.sh           # ✓ Helper functions
│   └── variables.sh         # ✓ Default variables
├── tests/
│   ├── run_tests.sh         # ✓ Basic test runner
│   └── bats/
│       └── lock-states.bats # ✓ BATS test suite
├── README.md                # ✓ Documentation
├── PLUGIN-STRUCTURE.md      # This file
└── LICENSE                   # License (to be added)
```

## 📋 File Descriptions

### Core Files

1. **`lock-states.tmux`**
   - Main plugin entry point
   - Executable bash script
   - Sets default tmux options
   - Sources helper scripts
   - Binds update key if configured

2. **`scripts/lockkeys-detect.sh`**
   - Reads lock states from `/sys/class/leds/`
   - Writes to `/tmp/lockkeys-$USER.state`
   - Outputs simple `key:state` format
   - Validates state file

3. **`scripts/lockkeys-tmux.sh`**
   - Enhanced TMUX display script
   - Supports individual lock selection (`--caps`, `--num`, `--scroll`)
   - Supports simple mode (`--simple`)
   - Reads tmux options for configuration

4. **`scripts/lockkeys-tmux-basic.sh`**
   - Basic display script (two modes)
   - Descriptive or simple output
   - Color-coded states

5. **`scripts/lockkeys-tmux-variable.sh`**
   - TMUX variable integration
   - Auto-detection fallback
   - Forwards arguments to enhanced script

### Helper Files

6. **`scripts/helpers.sh`**
   - Common functions (option reading, path resolution)
   - Logging functions
   - Command existence checks

7. **`scripts/variables.sh`**
   - Default variables
   - Color definitions
   - Plugin configuration

### Test Files

8. **`tests/run_tests.sh`**
   - Basic test runner
   - Verifies file existence and executability
   - Tests detection and state file creation

9. **`tests/bats/lock-states.bats`**
   - BATS test suite
   - Comprehensive plugin testing
   - Flag behavior verification

### Documentation

10. **`README.md`**
    - Plugin overview
    - Installation instructions
    - Usage examples
    - Configuration options

11. **`PLUGIN-STRUCTURE.md`** (this file)
    - Detailed file structure
    - Component relationships
    - Development notes

## 🔧 Component Relationships

```mermaid
graph TD
    A[lock-states.tmux] -->|sources| B[helpers.sh]
    A -->|sources| C[variables.sh]
    A -->|calls| D[lockkeys-detect.sh]
    D -->|writes| E[/tmp/lockkeys-state]
    F[lockkeys-tmux.sh] -->|reads| E
    F -->|uses| B
    F -->|uses| C
    G[lockkeys-tmux-variable.sh] -->|calls| F
    H[tests] -->|tests| A
    H -->|tests| D
    H -->|tests| F
```

## 🚀 Workflow

1. **User presses lock key** → Hyprland executes `lockkeys-detect.sh`
2. **Detection script** reads `/sys/class/leds/*lock/brightness` → writes state file
3. **TMUX display script** reads state file → formats output
4. **Status line** shows colored lock states via `#lock_states`

## 📦 TPM Integration

The plugin follows TPM conventions:
- Executable `.tmux` file as entry point
- Scripts in `scripts/` directory
- Tests in `tests/` directory
- Comprehensive README

## 🎯 Key Features

✅ **TPM-compatible** - Follows TPM plugin structure  
✅ **Modular** - Separate scripts for detection, display, helpers  
✅ **Testable** - BATS test suite included  
✅ **Documented** - README and structure documentation  
✅ **Production-ready** - Error handling, validation, defaults

## 📝 Development Notes

### Adding New Features

1. Add script to `scripts/` directory
2. Make it executable (`chmod +x`)
3. Source in `lock-states.tmux` if needed
4. Add tests to `tests/bats/`
5. Update README

### Testing

```bash
# Run basic tests
./tests/run_tests.sh

# Run BATS tests (requires bats installed)
bats tests/bats/
```

### Debugging

```bash
# Source plugin directly
source ~/.tmux/plugins/tmux-lock-states/lock-states.tmux

# Check tmux options
tmux show-options -g | grep lock

# Check key bindings
tmux list-keys | grep lock
```

## 🔗 References

- TPM Plugin Guide: https://github.com/tmux-plugins/tpm/blob/master/docs/how_to_create_plugin.md
- Example Plugin: https://github.com/tmux-plugins/tmux-example-plugin
- BATS Testing: https://github.com/bats-core/bats-core

---

**Status**: Complete and tested  
**License**: MIT  
**Maintainer**: Claude AI Assistant