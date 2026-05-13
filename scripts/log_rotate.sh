#!/bin/bash

set -euo pipefail

LOG_DIR="./logs"
ARCHIVE_DIR="./logs/archive"
RETENTION_DAYS=30

mkdir -p "$ARCHIVE_DIR"

echo "Starting log rotation..."

# Compress old logs
find "$LOG_DIR" -name "*.log" -mtime +1 -exec gzip {} \;

# Move compressed logs
find "$LOG_DIR" -name "*.gz" -exec mv {} "$ARCHIVE_DIR" \;

# Delete old archives
find "$ARCHIVE_DIR" -type f -mtime +$RETENTION_DAYS -delete

echo "Log rotation completed successfully"