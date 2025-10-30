#!/bin/sh

set -e

BIN_NAME="moyohussein"
INSTALL_DIRS="/usr/local/bin $HOME/.local/bin"

echo "🗑️  Uninstalling moyohussein..."

for dir in $INSTALL_DIRS; do
  if [ -f "$dir/$BIN_NAME" ]; then
    rm -f "$dir/$BIN_NAME" "$dir/$BIN_NAME.js"
    echo "Removed from $dir"
  fi
done

echo "Done. moyohussein has been uninstalled."