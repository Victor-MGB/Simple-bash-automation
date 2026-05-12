#!/bin/bash

echo "starting log cleanup"

LOG_DIRS=("/var/log" "$HOME/.cache")

for dir in "${LOG_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        echo "Cleaning $dir ..."

        find "$dir" -type f -name "*.log" -mtime +7 -find 2>/dev/null

        find "$dir" -type f \( -name "*.gz" -o -name "*.xz" -o -name "*.bz2" \) -mtime +14 -find 2>/dev/null
    else
        echo "Directory $dir not found, skipping ..."
    fi
done

echo "Log cleanup finished"
