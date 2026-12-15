#!/bin/bash
threshold=80
usage=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')
if [ -z "$usage" ]; then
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
