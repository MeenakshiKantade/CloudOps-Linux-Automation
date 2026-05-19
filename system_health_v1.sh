#!/bin/bash
REPORT_FILE="./server_health_report.txt"

echo "=== SERVER HEALTH CHECK ($(date)) ===" > $REPORT_FILE

DISK_USAGE=$(df / | grep '/' | grep -o '[0-9]\+%' | sed 's/%//')
echo "Current Disk Usage: $DISK_USAGE%" >> $REPORT_FILE

if [ "$DISK_USAGE" -gt 80 ]
then
    echo "WARNING: Disk space critical!" >> $REPORT_FILE
else
    echo "Disk space is healthy." >> $REPORT_FILE
fi

echo "Maintenance completed successfully." >> $REPORT_FILE
