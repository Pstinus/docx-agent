#!/bin/bash
# uninstall.sh - Remove DOC to DOCX Folder Action

echo "=== Uninstalling DOC to DOCX Converter ==="
echo

SCRIPT_NAME="Convert DOC to DOCX.scpt"
FOLDER_ACTIONS_DIR="$HOME/Library/Scripts/Folder Action Scripts"
INSTALLED_SCRIPT="$FOLDER_ACTIONS_DIR/$SCRIPT_NAME"

# Detach from Downloads folder
echo "Detaching from Downloads folder..."
osascript <<'EOF' 2>/dev/null || true
tell application "System Events"
    set downloadsPath to (path to downloads folder) as text

    if exists folder action downloadsPath then
        set theAction to folder action downloadsPath
        set scriptPath to ((path to home folder) as text) & "Library:Scripts:Folder Action Scripts:Convert DOC to DOCX.scpt"

        if exists script scriptPath of theAction then
            delete script scriptPath of theAction
        end if
    end if
end tell
EOF

# Remove the compiled script
echo "Removing script..."
rm -f "$INSTALLED_SCRIPT"

echo
echo "=== Uninstallation Complete ==="
echo
echo "The Folder Action has been removed."
echo "To reinstall: Run ./install.sh"
