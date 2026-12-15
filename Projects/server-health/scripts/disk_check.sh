#!/bin/bash
export LC_ALL=C
umask 077
threshold=80
usage=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')
if ! [[ $usage =~ ^[0-9]+$ ]]; then
    echo "ERROR: Unable to read disk usage."
    exit 2
fi
echo "Disk Usage: $usage%"
if [ "$usage" -ge "$threshold" ]; then
    echo "WARNING: High disk usage!"
    exit 1
else
    echo "Disk status: Healthy"
    exit 0
fi
