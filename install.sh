#!/usr/bin/env bash
set -euo pipefail

APP_ID="cockpit-desktop"
APP_NAME="Cockpit Desktop"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

BIN_SRC="${ROOT_DIR}/src-tauri/target/release/${APP_ID}"
if [[ ! -f "$BIN_SRC" ]]; then
  echo "Binary not found: $BIN_SRC"
  echo "Please run: npm install && npm run tauri build"
  exit 1
fi

# User-local install paths
INSTALL_BIN="${HOME}/.local/bin"
INSTALL_APPS="${HOME}/.local/share/applications"
INSTALL_ICONS_128="${HOME}/.local/share/icons/hicolor/128x128/apps"

mkdir -p "$INSTALL_BIN" "$INSTALL_APPS" "$INSTALL_ICONS_128"

# Install binary
install -m 0755 "$BIN_SRC" "${INSTALL_BIN}/${APP_ID}"

# Install icon
ICON_SRC="${ROOT_DIR}/icons/${APP_ID}.png"
if [[ -f "$ICON_SRC" ]]; then
  install -m 0644 "$ICON_SRC" "${INSTALL_ICONS_128}/${APP_ID}.png"
fi

# Desktop entry
DESKTOP_FILE="${INSTALL_APPS}/${APP_ID}.desktop"
cat > "$DESKTOP_FILE" <<EOF
[Desktop Entry]
Name=${APP_NAME}
Comment=Native desktop wrapper for Cockpit
Exec=${APP_ID}
Icon=${APP_ID}
Terminal=false
Type=Application
Categories=System;Administration;
StartupWMClass=${APP_ID}
EOF

chmod 0644 "$DESKTOP_FILE"

# Refresh desktop cache (KDE)
command -v kbuildsycoca6 >/dev/null 2>&1 && kbuildsycoca6 || true

echo "Installed: ${APP_NAME}"
