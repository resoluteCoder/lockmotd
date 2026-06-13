#!/bin/bash
# Runs the message picker once and prints the resulting login/lock screen message.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

"$SCRIPT_DIR/lockmotd.sh"

echo "Current login/lock screen message:"
defaults read /Library/Preferences/com.apple.loginwindow LoginwindowText
