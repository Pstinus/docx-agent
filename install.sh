#!/bin/bash
# install.sh - Install DOC to DOCX Folder Action

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPT_NAME="Convert DOC to DOCX.scpt"
SCRIPT_SOURCE="$SCRIPT_DIR/Convert DOC to DOCX.applescript"
FOLDER_ACTIONS_DIR="$HOME/Library/Scripts/Folder Action Scripts"
INSTALLED_SCRIPT="$FOLDER_ACTIONS_DIR/$SCRIPT_NAME"

echo "=== Installing DOC to DOCX Converter ==="
echo

# Check for Microsoft Word
if [ ! -d "/Applications/Microsoft Word.app" ]; then
    echo "Error: Microsoft Word is not installed."
    echo "Please install Microsoft Word and try again."
    exit 1
fi

# Create Folder Action Scripts directory
mkdir -p "$FOLDER_ACTIONS_DIR"

# Compile and install the AppleScript
echo "Compiling AppleScript..."
osacompile -o "$INSTALLED_SCRIPT" "$SCRIPT_SOURCE"

# Attach to Downloads folder and enable
echo "Attaching to Downloads folder..."
osascript <<'EOF'
tell application "System Events"
    set folder actions enabled to true

    set downloadsPath to (path to downloads folder) as text

    if not (exists folder action downloadsPath) then
        make new folder action at end of folder actions with properties {name:downloadsPath, path:downloadsPath}
    end if

    set theAction to folder action downloadsPath
    set scriptPath to ((path to home folder) as text) & "Library:Scripts:Folder Action Scripts:Convert DOC to DOCX.scpt"

    if not (exists script scriptPath of theAction) then
        make new script at end of scripts of theAction with properties {name:"Convert DOC to DOCX.scpt", path:scriptPath}
    end if

    set enabled of theAction to true
end tell
EOF

echo
echo "=== Installation Complete ==="
echo
echo "The converter is now active. When you add a .doc file to"
echo "~/Downloads, it will automatically:"
echo "  1. Convert it to .docx using Microsoft Word"
echo "  2. Delete the original .doc file"
echo "  3. Show a notification when done"
echo
echo "To manage: Open 'Folder Actions Setup' in Spotlight"
echo "To uninstall: Run ./uninstall.sh"
