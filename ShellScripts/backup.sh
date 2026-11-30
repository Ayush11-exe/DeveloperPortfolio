#!/bin/bash
# Author: Ayush
# Description: Creates a compressed backup of a folder

# Check that an argument was given
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# Check that the folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILENAME="backup_${TIMESTAMP}.tar.gz"
DEST="$BACKUP_DIR/$FILENAME"

# Create the archive
if tar -czf "$DEST" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$DEST" | cut -f1)
    echo "Backup successful!"
    echo "File: $FILENAME"
    echo "Size: $SIZE"
    echo "$TIMESTAMP - SUCCESS - $FILENAME ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed."
    echo "$TIMESTAMP - FAILED - $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
