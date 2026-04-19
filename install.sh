#!/usr/bin/env bash
# Install omarchy-session scripts to ~/.local/bin
set -euo pipefail

INSTALL_DIR="$HOME/.local/bin"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$INSTALL_DIR"

for script in omarchy-session-save omarchy-session-restore omarchy-session-close omarchy-session-list omarchy-session-delete; do
    cp "$SCRIPT_DIR/$script" "$INSTALL_DIR/$script"
    chmod +x "$INSTALL_DIR/$script"
    echo "Installed: $INSTALL_DIR/$script"
done

echo "Done! Make sure ~/.local/bin is in your PATH."
