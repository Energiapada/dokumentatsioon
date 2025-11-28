#!/bin/bash
# Wrapper script to run Cursor AppImage with sandboxing disabled
# This fixes the "setuid sandbox" and namespace errors in restricted environments

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Try to find Cursor AppImage (supports different versions)
if [ -n "$1" ] && [[ "$1" == *.AppImage ]]; then
    # If first argument is an AppImage, use it
    CURSOR_APPIMAGE="$1"
    shift
elif [ -f "${SCRIPT_DIR}/Cursor-2.1.39-x86_64.AppImage" ]; then
    CURSOR_APPIMAGE="${SCRIPT_DIR}/Cursor-2.1.39-x86_64.AppImage"
else
    # Try to find any Cursor AppImage in the current directory
    CURSOR_APPIMAGE=$(find "$SCRIPT_DIR" -maxdepth 1 -name "Cursor-*.AppImage" -type f | head -n 1)
    if [ -z "$CURSOR_APPIMAGE" ]; then
        echo "Error: Cursor AppImage not found"
        echo "Usage: $0 [path-to-Cursor.AppImage] [additional-args...]"
        echo "Or place Cursor-*.AppImage in the same directory as this script."
        exit 1
    fi
fi

# Check if AppImage exists
if [ ! -f "$CURSOR_APPIMAGE" ]; then
    echo "Error: Cursor AppImage not found at $CURSOR_APPIMAGE"
    exit 1
fi

# Make AppImage executable if it isn't already
chmod +x "$CURSOR_APPIMAGE"

# Run Cursor with sandboxing disabled
# --no-sandbox: Disables the Chromium sandbox
# --disable-setuid-sandbox: Disables the setuid sandbox
# --disable-dev-shm-usage: Prevents /dev/shm issues in containers
exec "$CURSOR_APPIMAGE" \
    --no-sandbox \
    --disable-setuid-sandbox \
    --disable-dev-shm-usage \
    "$@"
