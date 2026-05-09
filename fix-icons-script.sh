#!/bin/bash

# 1. Grab the exact App ID of the currently focused window using Niri
APP_ID=$(niri msg windows | awk '/\(focused\)/,/Workspace ID:/' | grep "App ID:" | cut -d '"' -f 2 | head -n 1)

if [ -z "$APP_ID" ]; then
    notify-send "Icon Fixer" "❌ Could not detect the focused window."
    exit 1
fi

# 2. Extract the last word of the App ID to search for the .desktop file (e.g. "Studio" from "com.obsproject.Studio")
SHORT_NAME=$(echo "$APP_ID" | awk -F. '{print $NF}')

# 3. Search for the source .desktop file in standard folders
DIRS="/usr/share/applications /var/lib/flatpak/exports/share/applications"
SOURCE_FILE=$(find $DIRS -iregex ".*${APP_ID}.*\.desktop" 2>/dev/null | head -n 1)

if [ -z "$SOURCE_FILE" ]; then
    SOURCE_FILE=$(find $DIRS -iregex ".*${SHORT_NAME}.*\.desktop" 2>/dev/null | head -n 1)
fi

if [ -z "$SOURCE_FILE" ]; then
    notify-send "Icon Fixer" "❌ Could not find a system .desktop file for: $APP_ID"
    exit 1
fi

# 4. Create local applications folder just in case
mkdir -p "$HOME/.local/share/applications"
TARGET_FILE="$HOME/.local/share/applications/${APP_ID}.desktop"

# 5. Copy the file and inject the Wayland fix
cp "$SOURCE_FILE" "$TARGET_FILE"

if ! grep -qi "StartupWMClass=${APP_ID}" "$TARGET_FILE"; then
    echo "StartupWMClass=${APP_ID}" >> "$TARGET_FILE"
fi

# 6. Update database and notify you!
update-desktop-database ~/.local/share/applications/
notify-send "Icon Fixer" "🎉 Fixed icon for: $APP_ID\n\nRestart the app to see your Tela icon!"
