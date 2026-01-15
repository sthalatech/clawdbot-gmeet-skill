#!/bin/bash
set -e

SKILL_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Installing google-meet skill..."

# Check for Chrome
if ! command -v google-chrome &> /dev/null; then
    echo "Warning: Google Chrome not found."
    echo "Install with:"
    echo "  wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb"
    echo "  sudo dpkg -i google-chrome-stable_current_amd64.deb"
fi

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "Error: Python 3 is required"
    exit 1
fi

# Check requests
if ! python3 -c "import requests" 2>/dev/null; then
    echo "Installing requests..."
    pip3 install --user requests 2>/dev/null || sudo apt-get install -y python3-requests
fi

# Create symlink
mkdir -p ~/.local/bin
ln -sf "$SKILL_DIR/meet-cli" ~/.local/bin/meet-cli

echo ""
echo "Installation complete!"
echo ""
echo "Make sure ~/.local/bin is in your PATH:"
echo '  export PATH="$PATH:$HOME/.local/bin"'
echo ""
echo "Next steps:"
echo "  1. Ensure browser config in ~/.clawdbot/clawdbot.json"
echo "  2. Start gateway: clawdbot gateway"
echo "  3. Login to Google: meet-cli auth"
echo "  4. Join meetings: meet-cli join <code>"
