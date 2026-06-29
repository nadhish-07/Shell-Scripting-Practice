#!/bin/bash

echo "=================================="
echo "       SYSTEM HEALTH REPORT"
echo "=================================="

echo "Hostname          : $(hostname)"
echo "Current User      : $(whoami)"
echo "Current Directory : $(pwd)"
echo "Date and Time     : $(date)"
echo "Operating System  : $(uname)"
echo "Kernel Version    : $(uname -r)"

echo ""
echo "=================================="
echo "SYSTEM UPTIME"
echo "=================================="
uptime

echo ""
echo "=================================="
echo "DISK USAGE"
echo "=================================="
df -h

echo ""
echo "=================================="
echo "MEMORY USAGE"
echo "=================================="


echo ""
echo "=================================="
echo "RUNNING PROCESSES"
echo "=================================="
ps -ef | head -10

echo ""
echo "=================================="
echo "REPORT COMPLETED SUCCESSFULLY"
echo "=================================="