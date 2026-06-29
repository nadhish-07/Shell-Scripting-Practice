#!/bin/bash

LOG_FILE="application.log"
REPORT_FILE="log-analyzer-report.txt"

echo "=============================="
echo "      LOG ANALYSIS REPORT"
echo "=============================="

if [ -f "$LOG_FILE" ]
then
    echo "Log file found: $LOG_FILE"
else
    echo "Log file not found: $LOG_FILE"
    exit 1
fi

INFO_COUNT=$(grep "INFO" "$LOG_FILE" | wc -l)
WARNING_COUNT=$(grep "WARNING" "$LOG_FILE" | wc -l)
ERROR_COUNT=$(grep "ERROR" "$LOG_FILE" | wc -l)
TOTAL_LINES=$(wc -l < "$LOG_FILE")

{
echo ""
echo "INFO Messages    : $INFO_COUNT"
echo "WARNING Messages : $WARNING_COUNT"
echo "ERROR Messages   : $ERROR_COUNT"
echo "Total Log Lines  : $TOTAL_LINES"

echo ""
echo "Last 5 Log Entries:"
tail -n 5 "$LOG_FILE"

echo ""
echo "Analysis Completed Successfully"

} | tee "$REPORT_FILE"