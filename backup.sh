#!/bin/bash

echo "Starting backup..."

# Folders to back up
SOURCE_DIRS=(
    "$HOME/Documents"
    "$HOME/Desktop"
    "$HOME/projects"
)

# Backup destination
BACKUP_DIR="$HOME/backups"

# Create backup folder with date
DATE=$(date +%Y-%m-%d)
DESTINATION="$BACKUP_DIR/backup-$DATE"

mkdir -p "$DESTINATION"

# Copy files
for dir in "${SOURCE_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        echo "Backing up $dir ..."
        cp -r "$dir" "$DESTINATION"
    else
        echo "$dir not found, skipping..."
    fi
done

echo "Backup completed successfully!"
echo "Files saved to: $DESTINATION"