#!/bin/bash

set -euo pipefail

THRESHOLD="${1:-80}"
PROCESS_THRESHOLD="${2:-300}"

if ! [[ "$THRESHOLD" =~ ^[0-9]+$ ]] || (( THRESHOLD < 1 || THRESHOLD > 100 )); then
    echo "Usage: $0 [threshold_percentage]"
    echo "Threshold must be between 1 and 100."
    exit 1
fi
if ! [[ "$PROCESS_THRESHOLD" =~ ^[0-9]+$ ]] || (( PROCESS_THRESHOLD < 1 )); then
    echo "Process threshold must be a positive integer."
    exit 1
fi

if ! [[ "$PROCESS_THRESHOLD" =~ ^[0-9]+$ ]] || (( PROCESS_THRESHOLD < 1 )); then
    echo "Process threshold must be a positive integer."
    exit 1
fi

echo "======================================"
echo "       SYSTEM HEALTH MONITOR"
echo "======================================"
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Warning Threshold: ${THRESHOLD}%"
echo "Process Count Threshold: ${PROCESS_THRESHOLD}"

read -r cpu user nice system idle iowait irq softirq steal _ < /proc/stat
IDLE1=$((idle + iowait))
TOTAL1=$((user + nice + system + idle + iowait + irq + softirq + steal))

sleep 1

read -r cpu user nice system idle iowait irq softirq steal _ < /proc/stat
IDLE2=$((idle + iowait))
TOTAL2=$((user + nice + system + idle + iowait + irq + softirq + steal))

TOTAL_DIFF=$((TOTAL2 - TOTAL1))
IDLE_DIFF=$((IDLE2 - IDLE1))

if (( TOTAL_DIFF > 0 )); then
    CPU_USAGE=$(( (TOTAL_DIFF - IDLE_DIFF) * 100 / TOTAL_DIFF ))
else
    CPU_USAGE=0
fi

MEMORY_USAGE=$(awk '
    /^MemTotal:/ { total=$2 }
    /^MemAvailable:/ { available=$2 }
    END {
        if (total > 0) printf "%.0f", (total-available)*100/total
        else print 0
    }
' /proc/meminfo)

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

check_status() {
    NAME="$1"
    USAGE="$2"

    if (( USAGE >= THRESHOLD )); then
        STATUS="WARNING"
    else
        STATUS="OK"
    fi

    printf "%-18s %3s%%   %s\n" "$NAME" "$USAGE" "$STATUS"
}
check_process_status() {
    if (( PROCESS_COUNT >= PROCESS_THRESHOLD )); then
        STATUS="WARNING"
    else
        STATUS="OK"
    fi

    printf "%-18s %3s     %s\n" "Running Processes" "$PROCESS_COUNT" "$STATUS"
}
echo ""
echo "RESOURCE UTILIZATION"
echo "--------------------------------------"
check_status "CPU Usage" "$CPU_USAGE"
check_status "Memory Usage" "$MEMORY_USAGE"
check_status "Disk Usage (/)" "$DISK_USAGE"
check_process_status
echo "--------------------------------------"
echo "System health check completed."
