#!/bin/sh
set -e

DESKTOP_FILE="${HOME}/.local/share/applications/augustus-updater.desktop"
ICON_URL="https://raw.githubusercontent.com/orffen/augustus-updater/main/assets/augustus-updater.png"
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
UPDATER_EXE="augustus-updater-linux-amd64"

cd "$SCRIPT_DIR"

if [ ! -f "$UPDATER_EXE" ]; then
    echo "Please put this file in the same folder as $UPDATER_EXE"
    exit 1
fi

icon_file="${ICON_URL##*/}"
if [ ! -f "$icon_file" ]; then
    curl -sLO "$ICON_URL"
    echo "Downloaded icon from $ICON_URL"
    chmod 644 "$icon_file"
fi

mkdir -p "$(dirname "$DESKTOP_FILE")"

cat << EOF > "$DESKTOP_FILE"
[Desktop Entry]
Type=Application
Name=Augustus Updater
Comment=The Augustus Updater is a simple utility to automatically check for and download the latest Augustus Unstable build for your platform before running it.
Exec=${SCRIPT_DIR}/${UPDATER_EXE}
Path=$SCRIPT_DIR
Icon=${SCRIPT_DIR}/${icon_file}
Terminal=true
Categories=Game;
EOF

chmod +x "$DESKTOP_FILE"

echo "Created $DESKTOP_FILE"
