#!/bin/bash
# Author: kartikay

if [ -z "$1" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

if [ ! -d "$1" ]; then
  echo "Error: Folder '$1' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"

tar -czf "$ARCHIVE_PATH" "$1"

SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
echo "Backup created: $ARCHIVE_NAME (Size: $SIZE)"
echo "[$TIMESTAMP] SUCCESS: Created $ARCHIVE_PATH ($SIZE)" >> "$BACKUP_DIR/backup.log"
