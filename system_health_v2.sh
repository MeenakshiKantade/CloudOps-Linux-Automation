#!/bin/bash
REPORT_FILE="./server_health_report.txt"

echo "=== SERVER HEALTH CHECK ($(date)) ===" > $REPORT_FILE

# Extracting the raw number safely using pattern matching
DISK_USAGE=$(df / | grep '/' | grep -o '[0-9]\+%' | sed 's/%//')
echo "Current Disk Usage: $DISK_USAGE%" >> $REPORT_FILE

if [ "$DISK_USAGE" -gt 80 ]
then
    echo "WARNING: Disk space critical!" >> $REPORT_FILE
else
    echo "Disk space is healthy." >> $REPORT_FILE
fi

# Storage Saving: Compress logs directly into the current folder using a simple name
echo "Archiving historical system logs..." >> $REPORT_FILE
tar -czf "log_backup_$(date +%F).tar.gz" app_error.log security.log

echo "Maintenance and compression completed successfully." >> $REPORT_FILE
