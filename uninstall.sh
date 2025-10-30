#!/bin/sh

set -e

BIN_NAME="moyohussein-cli"
INSTALL_DIRS="/usr/local/bin $HOME/.local/bin"

echo "🗑️  Uninstalling moyohussein-cli..."

for dir in $INSTALL_DIRS; do
  if [ -f "$dir/$BIN_NAME" ]; then
    rm -f "$dir/$BIN_NAME" "$dir/$BIN_NAME.js"
    echo "Removed from $dir"
  fi
done

echo "Done. moyohussein-cli has been uninstalled."