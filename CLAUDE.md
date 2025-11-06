# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

`nostr-relay-select` is a shell-based fuzzy finder for Nostr relays. It fetches relays from nostr.watch API, caches them locally, and provides interactive selection via fzf with a Ctrl-N keybinding integration for Bash, Zsh, and Fish shells.

## Architecture

The project consists of three main components:

1. **Core Script** (`nostr-relay-select`): Bash script that handles API fetching, caching, and fzf integration
2. **Shell Integration Files** (`nostr-relay.{zsh,bash,fish}`): Shell-specific keybinding widgets that inject selected relays into the command line
3. **Installation Script** (`install.sh`): Sets up symlinks and validates dependencies

### Data Flow

- Cache location: `$XDG_CACHE_HOME/nostr-relays/list.json` (defaults to `~/.cache/nostr-relays/`)
- API endpoint: `https://api.nostr.watch/v1/online`
- Cache TTL: 3600 seconds (1 hour) by default, configurable via `NOSTR_RELAY_CACHE_TTL`

### Shell Widget Architecture

Each shell integration file implements the same pattern:
1. Locate the `nostr-relay-select` script (via PATH or relative to the integration file)
2. Run `nostr-relay-select --select` to get user selection
3. Insert selected relay URL(s) at the current cursor position in the command line
4. Bind this widget to Ctrl-N

**Platform differences:**
- Zsh: Uses `LBUFFER`, `zle -N`, and `bindkey`
- Bash: Uses `READLINE_LINE`, `READLINE_POINT`, and `bind -x`
- Fish: Uses `commandline -i`, `bind`, and `status -f`

## Development Commands

### Testing the Core Script

```bash
# List all relays (will fetch if cache is stale)
./nostr-relay-select

# Force refresh from API
./nostr-relay-select --refresh

# Interactive selection
./nostr-relay-select --select

# Show cache information
./nostr-relay-select --info
```

### Testing Shell Integration

After modifying shell integration files, test by:

```bash
# Source the modified file
source nostr-relay.zsh  # or .bash or .fish

# Test the keybinding by typing a partial command and pressing Ctrl-N
# Or test the functions/aliases directly
relay
nrs --info
```

### Installation Testing

```bash
./install.sh
```

### Manual Cache Manipulation

```bash
# View cache directly
cat ~/.cache/nostr-relays/list.json | jq

# Clear cache to force refresh
rm -rf ~/.cache/nostr-relays/

# Check cache age
stat -c %Y ~/.cache/nostr-relays/list.json  # Linux
stat -f %m ~/.cache/nostr-relays/list.json  # macOS
```

## Dependencies

Required external tools (checked by both `install.sh` and `nostr-relay-select`):
- `curl`: Fetching from API
- `jq`: Parsing JSON relay list
- `fzf`: Interactive fuzzy selection

## Key Implementation Details

### Platform Compatibility

The script handles Linux vs macOS differences for `stat`:
- Linux: `stat -c %Y`
- macOS: `stat -f %m`

### Error Handling

- If API fetch fails and cache exists, falls back to stale cache with warning
- If API fetch fails and no cache exists, exits with error
- Validates dependencies before execution

### fzf Configuration

The fzf interface includes:
- `--multi`: Multiple selection with Tab
- `--bind='ctrl-r:reload(...)'`: Live refresh without exiting fzf
- Preview window showing the selected relay
- Custom header with usage instructions
