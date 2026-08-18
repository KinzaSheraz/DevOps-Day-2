#!/bin/bash

SOURCE_DIR="$HOME/day2-devops/app"
BACKUP_DIR="$HOME/day2-devops/backups"

TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/app-backup-$TIMESTAMP.tar.gz"

tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" .

echo "Backup created: $BACKUP_FILE"
