#!/bin/bash
# Dopl Gang: installs or updates the game from the latest GitHub release.
#   curl -sL https://raw.githubusercontent.com/Denizkaya00/dopl-gang/main/install.sh | bash
set -e

APP="/Applications/Dopl.app"
API="https://api.github.com/repos/Denizkaya00/dopl-gang/releases/latest"

echo "Dopl: en son sürüm aranıyor..."
URL=$(curl -fsSL "$API" | grep -o 'https://[^"]*\.dmg' | head -1)
if [ -z "$URL" ]; then
  echo "Sürüm bulunamadı. İnternet bağlantını kontrol et." >&2
  exit 1
fi

# Close a running copy so it can be replaced.
osascript -e 'quit app "Dopl"' >/dev/null 2>&1 || true
osascript -e 'quit app "Dopl Gang"' >/dev/null 2>&1 || true

TMP=$(mktemp -d)
trap 'hdiutil detach -quiet "$TMP/mnt" >/dev/null 2>&1 || true; rm -rf "$TMP"' EXIT

echo "İndiriliyor: $(basename "$URL")"
curl -fL --progress-bar -o "$TMP/dopl.dmg" "$URL"

mkdir "$TMP/mnt"
hdiutil attach -nobrowse -quiet -mountpoint "$TMP/mnt" "$TMP/dopl.dmg"

echo "Kuruluyor..."
rm -rf "$APP" "/Applications/Dopl Gang.app"  # the old name
ditto "$TMP/mnt/Dopl.app" "$APP"
xattr -dr com.apple.quarantine "$APP" 2>/dev/null || true

echo "Tamam. Oyun açılıyor."
open "$APP"
