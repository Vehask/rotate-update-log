#!/bin/bash

# Define the log directory and base name
LOG_DIR="/var/log/update-logs"
BASE_LOG="$LOG_DIR/update.log"

# Format: update-mm-yy.log
ARCHIVE_LOG="$LOG_DIR/update-$(date +%m-%y).log"

# Move the current log to the archive file (if it exists)
if [ -f "$BASE_LOG" ]; then
    mv "$BASE_LOG" "$ARCHIVE_LOG"
    touch "$BASE_LOG"
    chmod 644 "$BASE_LOG"
fi