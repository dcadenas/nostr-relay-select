# Fish shell integration for nostr-relay-select
# Source this file in your ~/.config/fish/config.fish:
#   source /path/to/nostr-relay.fish

# Function to select a relay and insert at cursor
function __nostr_relay_widget
    # Check if script is in PATH or use absolute path
    set -l script_cmd
    if command -v nostr-relay-select &> /dev/null
        set script_cmd nostr-relay-select
    else
        # Fallback to script location relative to this file
        set script_cmd (dirname (status -f))/nostr-relay-select
    end

    # Run the selection
    set -l selected ($script_cmd --select)

    # If a relay was selected, insert it at cursor
    if test -n "$selected"
        commandline -i -- $selected
    end

    # Redraw the prompt
    commandline -f repaint
end

# Bind to Ctrl-N (you can change this to your preference)
# In fish, you can also use Alt-n with \en
bind \cn __nostr_relay_widget

# Optional: Create abbreviations for command line usage
# (Fish uses abbreviations instead of aliases for better completion)
abbr -a nrs nostr-relay-select
abbr -a nrss nostr-relay-select --select
abbr -a nrsr nostr-relay-select --refresh

# Optional: Function for easy piping
function relay
    if test (count $argv) -eq 0
        # No arguments: interactive selection
        nostr-relay-select --select
    else
        # With arguments: pass through to nostr-relay-select
        nostr-relay-select $argv
    end
end
