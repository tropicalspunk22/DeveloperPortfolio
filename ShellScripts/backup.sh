#!/bin/bash
# Author: YOUR NAME
# Description: Creates a timestamped .tar.gz backup of a folder

# 1. Check that an argument was given
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# 2. Check that the folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist."
    exit 1
fi

# 3. Set up backup location and timestamp
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILENAME="backup_${TIMESTAMP}.tar.gz"

# 4. Create the archive
if tar -czf "$BACKUP_DIR/$FILENAME" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$BACKUP_DIR/$FILENAME" | cut -f1)
    echo "Backup successful!"
    echo "File: $FILENAME"
    echo "Size: $SIZE"
    echo "$TIMESTAMP - SUCCESS - $FILENAME ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed."
    echo "$TIMESTAMP - FAILED - $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
