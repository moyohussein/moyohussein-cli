#!/bin/sh

# install.sh - Install moyohussein CLI via curl

set -e

BIN_NAME="moyohussein-cli"
REPO="moyohussein/moyohussein-cli"
INSTALL_DIR="/usr/local/bin"

if [ ! -w "$INSTALL_DIR" 2>/dev/null ]; then
  INSTALL_DIR="$HOME/.local/bin"
  mkdir -p "$INSTALL_DIR"
  if ! echo ":$PATH:" | grep -q ":$INSTALL_DIR:"; then
    echo "⚠️  Warning: $INSTALL_DIR is not in your PATH"
    echo "   Add this to your shell config (e.g., ~/.bashrc or ~/.zshrc):"
    echo "   export PATH=\"\$PATH:$INSTALL_DIR\""
  fi
fi

echo "📥 Installing moyohussein CLI..."

# Create a temporary directory
TMP_DIR="/tmp/moyohussein-install-$$"
mkdir -p "$TMP_DIR"

# Download the necessary files
curl -fsSL -o "$TMP_DIR/index.js" "https://raw.githubusercontent.com/$REPO/main/dist/index.js"

# Create the executable
cat > "$TMP_DIR/$BIN_NAME" << EOF
#!/usr/bin/env node
require('$INSTALL_DIR/$BIN_NAME.js');
EOF

# Make files executable
chmod +x "$TMP_DIR/$BIN_NAME"

# Install files
mv "$TMP_DIR/index.js" "$INSTALL_DIR/$BIN_NAME.js"
mv "$TMP_DIR/$BIN_NAME" "$INSTALL_DIR/"

# Clean up
rm -rf "$TMP_DIR"

echo "✅ moyohussein installed! Run: $BIN_NAME"
echo "   To uninstall: curl -fsSL https://raw.githubusercontent.com/$REPO/main/uninstall.sh | sh"