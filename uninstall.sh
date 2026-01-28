#!/usr/bin/env bash
set -euo pipefail

APP_ID="cockpit-desktop"

INSTALL_BIN="${HOME}/.local/bin/${APP_ID}"
DESKTOP_FILE="${HOME}/.local/share/applications/${APP_ID}.desktop"

ICON_DIR_BASE="${HOME}/.local/share/icons/hicolor"
ICON_FILES=(
  "${HOME}/.local/share/icons/${APP_ID}.png"
  "${ICON_DIR_BASE}/128x128/apps/${APP_ID}.png"
  "${ICON_DIR_BASE}/64x64/apps/${APP_ID}.png"
  "${ICON_DIR_BASE}/48x48/apps/${APP_ID}.png"
  "${ICON_DIR_BASE}/32x32/apps/${APP_ID}.png"
  "${ICON_DIR_BASE}/24x24/apps/${APP_ID}.png"
  "${ICON_DIR_BASE}/16x16/apps/${APP_ID}.png"
  "${ICON_DIR_BASE}/scalable/apps/${APP_ID}.svg"
)

removed_any=false

rm_if_exists() {
  local path="$1"
  if [[ -e "$path" ]]; then
    rm -f "$path"
    removed_any=true
  fi
}

rm_if_exists "$INSTALL_BIN"
rm_if_exists "$DESKTOP_FILE"

for icon in "${ICON_FILES[@]}"; do
  rm_if_exists "$icon"
done

# Remove empty icon dirs (safe)
rmdir --ignore-fail-on-non-empty "${ICON_DIR_BASE}/128x128/apps" 2>/dev/null || true
rmdir --ignore-fail-on-non-empty "${ICON_DIR_BASE}/64x64/apps" 2>/dev/null || true
rmdir --ignore-fail-on-non-empty "${ICON_DIR_BASE}/48x48/apps" 2>/dev/null || true
rmdir --ignore-fail-on-non-empty "${ICON_DIR_BASE}/32x32/apps" 2>/dev/null || true
rmdir --ignore-fail-on-non-empty "${ICON_DIR_BASE}/24x24/apps" 2>/dev/null || true
rmdir --ignore-fail-on-non-empty "${ICON_DIR_BASE}/16x16/apps" 2>/dev/null || true
rmdir --ignore-fail-on-non-empty "${ICON_DIR_BASE}/scalable/apps" 2>/dev/null || true

# Refresh desktop cache (KDE)
command -v kbuildsycoca6 >/dev/null 2>&1 && kbuildsycoca6 || true

if [[ "$removed_any" == true ]]; then
  echo "Uninstalled: ${APP_ID}"
else
  echo "Nothing to uninstall: ${APP_ID}"
fi
