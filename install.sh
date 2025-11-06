#!/bin/bash

# Installation script for nostr-relay-select

set -euo pipefail

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/nostr-relays"

echo "Installing nostr-relay-select..."

# Check dependencies
echo -e "\n${YELLOW}Checking dependencies...${NC}"
missing_deps=()

if ! command -v curl &> /dev/null; then
    missing_deps+=("curl")
fi

if ! command -v jq &> /dev/null; then
    missing_deps+=("jq")
fi

if ! command -v fzf &> /dev/null; then
    missing_deps+=("fzf")
fi

if [[ ${#missing_deps[@]} -gt 0 ]]; then
    echo -e "${RED}Missing dependencies: ${missing_deps[*]}${NC}"
    echo "Please install them with your package manager:"
    echo "  sudo pacman -S ${missing_deps[*]}"
    echo "  # or"
    echo "  sudo apt install ${missing_deps[*]}"
    echo "  # or"
    echo "  brew install ${missing_deps[*]}"
    exit 1
else
    echo -e "${GREEN}✓ All dependencies found${NC}"
fi

# Create bin directory if it doesn't exist
if [[ ! -d "$BIN_DIR" ]]; then
    echo -e "\n${YELLOW}Creating $BIN_DIR...${NC}"
    mkdir -p "$BIN_DIR"
fi

# Create symlink
echo -e "\n${YELLOW}Creating symlink...${NC}"
ln -sf "$SCRIPT_DIR/nostr-relay-select" "$BIN_DIR/nostr-relay-select"
echo -e "${GREEN}✓ Symlinked to $BIN_DIR/nostr-relay-select${NC}"

# Create cache directory
echo -e "\n${YELLOW}Creating cache directory...${NC}"
mkdir -p "$CACHE_DIR"
echo -e "${GREEN}✓ Created $CACHE_DIR${NC}"

# Check if ~/.local/bin is in PATH
if [[ ":$PATH:" != *":$BIN_DIR:"* ]]; then
    echo -e "\n${YELLOW}Warning: $BIN_DIR is not in your PATH${NC}"
    echo "Add this to your shell config:"
    echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
fi

# Detect shell and provide appropriate integration instructions
echo -e "\n${GREEN}Installation complete!${NC}"
echo -e "\nTo enable the Ctrl-N keybinding, add one of these to your shell config:\n"

# Detect current shell
CURRENT_SHELL=$(basename "$SHELL")

if [[ "$CURRENT_SHELL" == "zsh" ]]; then
    echo -e "${GREEN}For Zsh (detected - your current shell):${NC}"
    echo -e "${YELLOW}echo 'source $SCRIPT_DIR/nostr-relay.zsh' >> ~/.zshrc${NC}"
    echo -e "${YELLOW}source ~/.zshrc${NC}"
    echo ""
fi

if [[ "$CURRENT_SHELL" == "bash" ]]; then
    echo -e "${GREEN}For Bash (detected - your current shell):${NC}"
    echo -e "${YELLOW}echo 'source $SCRIPT_DIR/nostr-relay.bash' >> ~/.bashrc${NC}"
    echo -e "${YELLOW}source ~/.bashrc${NC}"
    echo ""
fi

if [[ "$CURRENT_SHELL" == "fish" ]]; then
    echo -e "${GREEN}For Fish (detected - your current shell):${NC}"
    echo -e "${YELLOW}echo 'source $SCRIPT_DIR/nostr-relay.fish' >> ~/.config/fish/config.fish${NC}"
    echo -e "${YELLOW}source ~/.config/fish/config.fish${NC}"
    echo ""
fi

# Show all options if current shell is not one of the supported ones, or just show other options
if [[ "$CURRENT_SHELL" != "zsh" ]]; then
    echo "For Zsh:"
    echo "  echo 'source $SCRIPT_DIR/nostr-relay.zsh' >> ~/.zshrc"
    echo "  source ~/.zshrc"
    echo ""
fi

if [[ "$CURRENT_SHELL" != "bash" ]]; then
    echo "For Bash:"
    echo "  echo 'source $SCRIPT_DIR/nostr-relay.bash' >> ~/.bashrc"
    echo "  source ~/.bashrc"
    echo ""
fi

if [[ "$CURRENT_SHELL" != "fish" ]]; then
    echo "For Fish:"
    echo "  echo 'source $SCRIPT_DIR/nostr-relay.fish' >> ~/.config/fish/config.fish"
    echo "  source ~/.config/fish/config.fish"
    echo ""
fi

# Test if it works
echo -e "\n${YELLOW}Testing installation...${NC}"
if command -v nostr-relay-select &> /dev/null; then
    echo -e "${GREEN}✓ nostr-relay-select is now available in PATH${NC}"
    echo -e "\nTry it out:"
    echo "  nostr-relay-select --info"
    echo "  nostr-relay-select --select"
else
    echo -e "${RED}✗ nostr-relay-select is not in PATH${NC}"
    echo "Make sure ~/.local/bin is in your PATH and restart your shell"
fi
