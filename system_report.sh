#!/bin/bash

LOG="system-report.txt"

echo "===================================" >> $LOG
echo "System Report - $(date)" >> $LOG
echo "===================================" >> $LOG
echo "" >> $LOG

echo "Disk Usage:" >> $LOG
df -h >> $LOG
echo "" >> $LOG

echo "Memory Usage:" >> $LOG
free -h >> $LOG
echo "" >> $LOG

echo "Top Processes (by CPU):" >> $LOG
ps aux --sort=-%cpu | head -5 >> $LOG
echo "" >> $LOG

get_system_info() {
    echo "Device Name: $(hostname)"
    echo "Current User: $(whoami)"
}

echo "System Info:" >> $LOG
get_system_info >> $LOG
echo "" >> $LOG

get_uptime() {
    uptime
}

echo "Uptime:" >> $LOG
get_uptime >> $LOG
echo "" >> $LOG

check_cpu() {
    CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
    echo "CPU Usage: $CPU_USAGE%"

    if (( $(echo "$CPU_USAGE > 80" | bc -l) )); then
        echo "WARNING: CPU usage is HIGH!"
    fi
}

check_memory() {
    MEM_USAGE=$(free | awk '/Mem/ {printf("%.2f"), $3/$2 * 100}')
    echo "Memory Usage: $MEM_USAGE%"

    if (( $(echo "$MEM_USAGE > 80" | bc -l) )); then
        echo "WARNING: Memory usage is HIGH!"
    fi
}

echo "System Alerts:" >> $LOG
check_cpu >> $LOG
check_memory >> $LOG
echo "" >> $LOG

echo "Report finished." >> $LOG
echo "-----------------------------------" >> $LOG
echo "" >> $LOG
