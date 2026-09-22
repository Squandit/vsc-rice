#!/usr/bin/env bash
set -e

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
USER_DIR="$HOME/Library/Application Support/Code/User"

if ! command -v code &> /dev/null; then
    echo "Can't find 'code' on PATH. Open VS Code, press Cmd+Shift+P, run 'Shell Command: Install code command in PATH', then re-run this script."
    exit 1
fi

echo "Installing extensions..."
while IFS= read -r line; do
    ext="${line%%@*}"
    if [ -n "$ext" ]; then
        code --install-extension "$ext"
    fi
done < "$HERE/extensions.txt"

echo "Backing up your current settings (as .bak)..."
mkdir -p "$USER_DIR"
if [ -f "$USER_DIR/settings.json" ]; then
    cp "$USER_DIR/settings.json" "$USER_DIR/settings.json.bak"
fi
if [ -f "$USER_DIR/keybindings.json" ]; then
    cp "$USER_DIR/keybindings.json" "$USER_DIR/keybindings.json.bak"
fi

echo "Copying settings..."
cp "$HERE/settings.json" "$USER_DIR/settings.json"

echo ""
echo "Done. Restart VS Code."
echo "You still need the JetBrainsMono Nerd Font installed manually, it's not bundled here. See README.md."
