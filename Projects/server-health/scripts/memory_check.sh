#!/bin/bash
export LC_ALL=C
umask 077
threshold=80
usage=$(free -m | awk '/^Mem:/ {print int(($2-$7)*100/$2)}')
if ! [[ $usage =~ ^[0-9]+$ ]]; then
    echo "ERROR: Unable to read memory usage."
    exit 2
fi
echo "Memory Usage: $usage%"
if [ "$usage" -ge "$threshold" ]; then
    echo "WARNING: High memory usage!"
    exit 1
else
    echo "Memory status: Healthy"
    exit 0
fi
