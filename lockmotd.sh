#!/bin/bash
# Picks a random message from messages.txt and sets it as the
# macOS login/lock screen text (LoginwindowText).

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MESSAGES_FILE="$SCRIPT_DIR/messages.txt"
LOG_FILE="$HOME/Library/Logs/lockmotd.log"

if [[ ! -s "$MESSAGES_FILE" ]]; then
    echo "$(date): messages file missing or empty: $MESSAGES_FILE" >> "$LOG_FILE"
    exit 1
fi

# Pick a random non-empty, non-comment line
MESSAGE="$(grep -vE '^[[:space:]]*(#|$)' "$MESSAGES_FILE" | awk -v seed="$RANDOM$$" 'BEGIN{srand(seed)} {a[NR]=$0} END{print a[int(rand()*NR)+1]}')"

sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow LoginwindowText "$MESSAGE"

echo "$(date): set message -> $MESSAGE" >> "$LOG_FILE"
