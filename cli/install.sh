#!/usr/bin/env bash
set -euo pipefail

REPO="oosunoo/devflow-templates"
INSTALL_DIR="${DEVFLOW_HOME:-$HOME/.local/share/devflow}"
BIN_DIR="${DEVFLOW_BIN:-$HOME/.local/bin}"

echo "  Installing devflow..."

# Create directories
mkdir -p "$INSTALL_DIR" "$BIN_DIR"

# Download from GitHub
TAR_URL="https://github.com/$REPO/archive/main.tar.gz"
echo "  Fetching from $TAR_URL ..."
curl -sfL "$TAR_URL" | tar xz -C "$INSTALL_DIR" --strip-components=1

# Install CLI to PATH
ln -sf "$INSTALL_DIR/cli/devflow" "$BIN_DIR/devflow"
chmod +x "$BIN_DIR/devflow"

# PATH check
case ":$PATH:" in
  *:$BIN_DIR:*) ;;
  *) echo "  Add to your shell profile: export PATH=\"\$PATH:$BIN_DIR\"" ;;
esac

echo "  ✔ devflow installed to $BIN_DIR/devflow"
echo "  ✔ Templates at $INSTALL_DIR/templates"
echo
echo "  Run 'devflow init' to start a new project"
