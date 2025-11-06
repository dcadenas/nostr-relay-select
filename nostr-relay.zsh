# Zsh widget for nostr-relay-select
# Source this file in your ~/.zshrc:
#   source /path/to/nostr-relay.zsh

# Function to select a relay and insert at cursor
nostr-relay-widget() {
  # Check if script is in PATH or use absolute path
  local script_cmd
  if command -v nostr-relay-select &> /dev/null; then
    script_cmd="nostr-relay-select"
  else
    # Fallback to script location relative to this file
    local script_dir="${0:A:h}"
    script_cmd="$script_dir/nostr-relay-select"
  fi

  # Run the selection
  local selected
  selected=$($script_cmd --select)

  # If a relay was selected, insert it at cursor
  if [[ -n "$selected" ]]; then
    LBUFFER="${LBUFFER}${selected}"
    zle reset-prompt
  fi
}

# Register the widget
zle -N nostr-relay-widget

# Bind to Ctrl-N (you can change this to your preference)
# Other options: '^R' (Ctrl-R), '^[n' (Alt-N), '^Xn' (Ctrl-X then n)
bindkey '^N' nostr-relay-widget

# Optional: Create an alias for command line usage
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
