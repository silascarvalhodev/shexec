#!/usr/bin/env sh
set -euo pipefail
IFS=$'\n\t'

SHEXEC_DIR="$HOME/.shexec"
BIN_DIR="$SHEXEC_DIR/bin"
SHEXEC="$BIN_DIR/shexec"

echo "==> Installing shexec (shexec CLI) in $SHEXEC_DIR"

mkdir -p "$BIN_DIR"

INSTALL_URL="https://raw.githubusercontent.com/silascarvalhodev/shexec/master/src/shexec.sh"

if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$INSTALL_URL" -o "$SHEXEC"
elif command -v wget >/dev/null 2>&1; then
    wget -qO "$SHEXEC" "$INSTALL_URL"
else
    echo "Error: neither curl nor wget is available." >&2
    exit 1
fi

chmod +x "$SHEXEC"

SHELL_RC="$HOME/.bashrc"
[ -n "${ZSH_VERSION-}" ] && SHELL_RC="$HOME/.zshrc"

PROFILE_LINE="export PATH=\"$BIN_DIR:\$PATH\" # added by shexec installer"

if ! grep -Fxq "$PROFILE_LINE" "$SHELL_RC" 2>/dev/null; then
    echo "" >> "$SHELL_RC"
    echo "# shexec CLI" >> "$SHELL_RC"
    echo "$PROFILE_LINE" >> "$SHELL_RC"
    echo "Added shexec to PATH in $SHELL_RC"
fi

echo ""
echo "Installation complete!"
echo "To start using shexec immediately, run:"
echo "  source \"$SHELL_RC\""
echo ""
echo "Then you can run:"
echo "  shexec --help"