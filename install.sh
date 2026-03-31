#!/usr/bin/env bash
# ctrl-undo installer
# Usage: curl -fsSL https://raw.githubusercontent.com/apollostreetcompany/ctrl-undo/main/install.sh | bash

set -euo pipefail

REPO="https://raw.githubusercontent.com/apollostreetcompany/ctrl-undo/main"
INSTALL_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/ctrl-undo"

mkdir -p "$INSTALL_DIR"

echo "⌨️  Installing ctrl-undo..."

# Download both shell plugins
curl -fsSL "$REPO/ctrl-undo.zsh"  -o "$INSTALL_DIR/ctrl-undo.zsh"
curl -fsSL "$REPO/ctrl-undo.bash" -o "$INSTALL_DIR/ctrl-undo.bash"

# Detect shell and add source line
SHELL_NAME="$(basename "$SHELL")"
SOURCED=false

if [[ "$SHELL_NAME" == "zsh" ]]; then
  RC="$HOME/.zshrc"
  SOURCE_LINE="source \"$INSTALL_DIR/ctrl-undo.zsh\""
  if ! grep -qF "ctrl-undo" "$RC" 2>/dev/null; then
    echo "" >> "$RC"
    echo "# ctrl-undo: restore Ctrl+C'd commands with Ctrl+Y" >> "$RC"
    echo "$SOURCE_LINE" >> "$RC"
    SOURCED=true
  fi
elif [[ "$SHELL_NAME" == "bash" ]]; then
  RC="$HOME/.bashrc"
  SOURCE_LINE="source \"$INSTALL_DIR/ctrl-undo.bash\""
  if ! grep -qF "ctrl-undo" "$RC" 2>/dev/null; then
    echo "" >> "$RC"
    echo "# ctrl-undo: restore Ctrl+C'd commands with Ctrl+Y" >> "$RC"
    echo "$SOURCE_LINE" >> "$RC"
    SOURCED=true
  fi
else
  echo "⚠️  Unknown shell: $SHELL_NAME"
  echo "   Manually source the appropriate file:"
  echo "   zsh:  source $INSTALL_DIR/ctrl-undo.zsh"
  echo "   bash: source $INSTALL_DIR/ctrl-undo.bash"
  exit 0
fi

echo ""
echo "✅ ctrl-undo installed!"
if $SOURCED; then
  echo "   Added to $RC"
fi
echo ""
echo "   Restart your shell or run: source $RC"
echo ""
echo "   Usage:"
echo "   • Type a command, hit Ctrl+C — it's saved"
echo "   • Hit Ctrl+Y — it's back"
echo ""
