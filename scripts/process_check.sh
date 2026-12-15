#!/bin/bash
process="${1:-cron}"
if pgrep -x "$process" > /dev/null; then
    echo "$process is running."
    exit 0
else
    echo "WARNING: $process is not running!"
    exit 1
fi
