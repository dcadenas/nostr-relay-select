# Bash integration for nostr-relay-select
# Source this file in your ~/.bashrc:
#   source /path/to/nostr-relay.bash

# Function to select a relay and insert at cursor
__nostr_relay_select() {
  # Check if script is in PATH or use absolute path
  local script_cmd
  if command -v nostr-relay-select &> /dev/null; then
    script_cmd="nostr-relay-select"
  else
    # Fallback to script location relative to this file
    local script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    script_cmd="$script_dir/nostr-relay-select"
  fi

  # Run the selection
  local selected
  selected=$($script_cmd --select)

  # If a relay was selected, insert it at cursor position
  if [[ -n "$selected" ]]; then
    # Insert at current cursor position
    READLINE_LINE="${READLINE_LINE:0:$READLINE_POINT}${selected}${READLINE_LINE:$READLINE_POINT}"
    # Move cursor to end of inserted text
    READLINE_POINT=$((READLINE_POINT + ${#selected}))
  fi
}

# Bind to Ctrl-N (you can change this to your preference)
# Note: In bash, \C-n is Ctrl-N
bind -x '"\C-n": __nostr_relay_select'

# Optional: Create aliases for command line usage
alias nrs='nostr-relay-select'
alias nrss='nostr-relay-select --select'
alias nrsr='nostr-relay-select --refresh'

# Optional: Function for easy piping
relay() {
  if [[ $# -eq 0 ]]; then
    # No arguments: interactive selection
    nostr-relay-select --select
  else
    # With arguments: pass through to nostr-relay-select
    nostr-relay-select "$@"
  fi
}
