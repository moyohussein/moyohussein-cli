#!/bin/sh

# install.sh - Install moyohussein CLI via curl

set -e

BIN_NAME="moyohussein-cli"
REPO="moyohussein/moyohussein-cli"
INSTALL_DIR="/usr/local/bin"

if [ ! -w "$INSTALL_DIR" 2>/dev/null ]; then
  INSTALL_DIR="$HOME/.local/bin"
  mkdir -p "$INSTALL_DIR"
  if ! printf "%s" "$PATH" | grep -q "$INSTALL_DIR"; then
    echo "⚠️  Warning: $INSTALL_DIR is not in your \$PATH"
    echo "   Add this to your shell config (e.g., ~/.bashrc or ~/.zshrc):"
    echo "   export PATH=\"\$PATH:$INSTALL_DIR\""
  fi
fi

echo "📥 Installing moyohussein CLI..."

curl -fsSL -o "/tmp/$BIN_NAME.js" "https://raw.githubusercontent.com/$REPO/main/dist/$BIN_NAME.js"
cat > "/tmp/$BIN_NAME" << EOF
#!/bin/sh
exec node "\$(dirname "\$0")/${BIN_NAME}.js" "\$@"
EOF

chmod +x "/tmp/$BIN_NAME" "/tmp/$BIN_NAME.js"
mv "/tmp/$BIN_NAME" "$INSTALL_DIR/"
mv "/tmp/$BIN_NAME.js" "$INSTALL_DIR/"

echo "✅ moyohussein installed! Run: $BIN_NAME"
echo "   To uninstall: curl -fsSL https://raw.githubusercontent.com/$REPO/main/uninstall.sh | sh"