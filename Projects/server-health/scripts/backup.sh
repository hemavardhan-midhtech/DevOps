#!/bin/bash
export LC_ALL=C
umask 077
source="config.txt"
backup_dir="backups"
timestamp=$(date +%Y%m%d_%H%M%S)_$$
mkdir -p "$backup_dir"
if [ -f "$source" ]; then
    if cp "$source" "$backup_dir/config_$timestamp.txt"; then
        echo "Backup completed successfully."
        echo "Backup: $backup_dir/config_$timestamp.txt"
        exit 0
    else
        echo "ERROR: Backup failed!"
        exit 2
    fi
else
    echo "ERROR: Configuration file not found!"
    exit 2
fi
