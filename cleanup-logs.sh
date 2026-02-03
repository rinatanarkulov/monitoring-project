#!/bin/bash
LOG_DIR=~/monitoring-project/logs
MAX_AGE=7

echo "Removing logs older than $MAX_AGE days..."
find $LOG_DIR -name "*.log" -mtime +$MAX_AGE -delete
echo "Done. Remaining logs:"
ls -la $LOG_DIR
