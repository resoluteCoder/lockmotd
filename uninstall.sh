#!/bin/bash
# Removes the LockMOTD LaunchAgent. Leaves the sudoers rule and the last
# login-screen message in place; commands to remove those are printed below.

set -euo pipefail

LABEL="local.lockmotd"
PLIST_DEST="$HOME/Library/LaunchAgents/${LABEL}.plist"

launchctl bootout "gui/$(id -u)/$LABEL" >/dev/null 2>&1 || true
rm -f "$PLIST_DEST"

echo "LaunchAgent removed."
echo
echo "Optional cleanup:"
echo "    sudo rm /etc/sudoers.d/lockmotd"
echo "    sudo defaults delete /Library/Preferences/com.apple.loginwindow LoginwindowText"
