#!/bin/bash
export LC_ALL=C
umask 077
logfile="logs/app.log"
if [ ! -r "$logfile" ]; then
    echo "ERROR: Log file not found or unreadable!"
    exit 2
fi
count=$(grep -ic "ERROR" "$logfile")
if (( $? > 1 )); then exit 2; fi
echo "Total Error Entries: $count"
if [ "$count" -gt 0 ]; then

    echo "Inspect the local lab log for details."
    echo "WARNING: Application errors detected!"
    exit 1
else
    echo "Log status: Healthy"
    exit 0
fi
