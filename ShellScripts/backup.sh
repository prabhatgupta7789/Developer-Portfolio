#!/bin/bash
# Author: Prabhat Gupta
# Description: Creates a timestamped compressed backup of a target folder.

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Directory '$SOURCE_DIR' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")" 2>/dev/null

if [ $? -eq 0 ]; then
    FILE_SIZE=$(du -sh "$BACKUP_FILE" | awk '{print $1}')
    echo "Backup successful!"
    echo "File: $BACKUP_FILE"
    echo "Size: $FILE_SIZE"
    echo "[$TIMESTAMP] SUCCESS: Backed up '$SOURCE_DIR' to $BACKUP_FILE ($FILE_SIZE)" >> "$LOG_FILE"
else
    echo "Error: Backup failed."
    echo "[$TIMESTAMP] FAILED: Could not back up '$SOURCE_DIR'" >> "$LOG_FILE"
    exit 1
fi
