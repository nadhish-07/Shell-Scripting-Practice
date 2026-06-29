#!/bin/bash

REPORT_FILE="health-report-$(date +%Y-%m-%d_%H-%M-%S).log"

print_header() {
    echo "=================================="
    echo "       SYSTEM HEALTH REPORT"
    echo "=================================="
}

system_info() {
    echo "Hostname          : $(hostname)"
    echo "Current User      : $(whoami)"
    echo "Current Directory : $(pwd)"
    echo "Date and Time     : $(date)"
    echo "Operating System  : $(uname)"
    echo "Kernel Version    : $(uname -r)"
}

uptime_check() {
    echo ""
    echo "=================================="
    echo "SYSTEM UPTIME"
    echo "=================================="

    if command -v uptime >/dev/null 2>&1
    then
        uptime
    else
        echo "uptime command is not available in this system."
    fi
}

disk_check() {
    echo ""
    echo "=================================="
    echo "DISK USAGE"
    echo "=================================="
    df -h
}

memory_check() {
    echo ""
    echo "=================================="
    echo "MEMORY USAGE"
    echo "=================================="

    if command -v free >/dev/null 2>&1
    then
        free -m
    else
        echo "free command is not available in this system."
    fi
}

process_check() {
    echo ""
    echo "=================================="
    echo "RUNNING PROCESSES"
    echo "=================================="
    ps -ef | head -10
}

finish_report() {
    echo ""
    echo "=================================="
    echo "REPORT COMPLETED SUCCESSFULLY"
    echo "Report saved to: $REPORT_FILE"
    echo "=================================="
}

{
print_header
system_info
uptime_check
disk_check
memory_check
process_check
finish_report
} | tee "$REPORT_FILE"