# nostr-relay-select

Fast fuzzy-finding for Nostr relays. Press **Ctrl-N** to select relays from 700+ cached options.

![demo](https://github.com/user-attachments/assets/ce403731-6055-4b33-9617-63e3cc87b021)


## Install

```bash
./install.sh
```

Then add to your shell config:
```bash
# Zsh
source /path/to/nostr-relay.zsh

# Bash
source /path/to/nostr-relay.bash

# Fish
source /path/to/nostr-relay.fish
```

**Dependencies:** `curl`, `jq`, `fzf`

## Usage

Press **Ctrl-N** while typing to insert relay URL(s):

```bash
nak req -k 1 -l 10 <Ctrl-N>
# Opens fzf → Tab to select multiple → Enter
# Result: nak req -k 1 -l 10 wss://relay.damus.io wss://nostr.wine
```

Or use directly:
```bash
nak req -k 1 -l 15 $(nostr-relay-select --select)
```

## fzf Controls

- **Tab** - Select/deselect (multi-select)
- **Ctrl-R** - Refresh from API
- **Enter** - Confirm
- Type to search

## Configuration

Cache TTL (default 1 hour):
```bash
export NOSTR_RELAY_CACHE_TTL=7200  # 2 hours
```

## Data

Relays from [nostr.watch/api](https://api.nostr.watch/v1/online)

## License

MIT
