#!/bin/bash
logfile="logs/app.log"
if [ ! -r "$logfile" ]; then
    echo "ERROR: Log file not found or unreadable!"
    exit 2
fi
count=$(grep -ic "ERROR" "$logfile")
echo "Total Error Entries: $count"
if [ "$count" -gt 0 ]; then
    echo "Detected errors:"
    grep -i "ERROR" "$logfile"
    echo "WARNING: Application errors detected!"
    exit 1
else
    echo "Log status: Healthy"
    exit 0
fi
