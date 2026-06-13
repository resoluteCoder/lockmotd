#!/bin/bash
# Installs LockMOTD: copies the LaunchAgent plist to ~/Library/LaunchAgents,
# pointing it at this directory, and loads it.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LABEL="local.lockmotd"
PLIST_DEST="$HOME/Library/LaunchAgents/${LABEL}.plist"

chmod +x "$SCRIPT_DIR/lockmotd.sh"
mkdir -p "$HOME/Library/LaunchAgents"

sed "s|__SCRIPT_PATH__|$SCRIPT_DIR/lockmotd.sh|g" \
    "$SCRIPT_DIR/local.lockmotd.plist.template" > "$PLIST_DEST"

# Unload first in case this is a re-install
launchctl bootout "gui/$(id -u)/$LABEL" >/dev/null 2>&1 || true
launchctl bootstrap "gui/$(id -u)" "$PLIST_DEST"

echo "Installed and loaded LaunchAgent: $LABEL"
echo "It just ran once (RunAtLoad) and will run again on every future login."
echo
echo "One manual step remains. LockMOTD needs to write to a system preference"
echo "(the login/lock screen message), which normally requires a sudo password."
echo "To let it run without prompting at login, run:"
echo
echo "    sudo visudo -f /etc/sudoers.d/lockmotd"
echo
echo "and add this single line:"
echo
echo "    $(whoami) ALL=(root) NOPASSWD: /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow LoginwindowText *"
echo
echo "Then test it:"
echo
echo "    $SCRIPT_DIR/test.sh"
