#!/bin/bash

CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80
LOG_FILE="system_health.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d. -f1)
MEM_USAGE=$(free | awk '/Mem:/ {printf("%.0f", $3/$2 * 100)}')
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
PROC_COUNT=$(ps -e --no-headers | wc -l)

echo "[$TIMESTAMP] CPU: ${CPU_USAGE}% | MEM: ${MEM_USAGE}% | DISK: ${DISK_USAGE}% | PROCESSES: ${PROC_COUNT}" | tee -a "$LOG_FILE"

[ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ] && echo "[$TIMESTAMP] ALERT: CPU usage above ${CPU_THRESHOLD}% (${CPU_USAGE}%)" | tee -a "$LOG_FILE"
[ "$MEM_USAGE" -gt "$MEM_THRESHOLD" ] && echo "[$TIMESTAMP] ALERT: Memory usage above ${MEM_THRESHOLD}% (${MEM_USAGE}%)" | tee -a "$LOG_FILE"
[ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ] && echo "[$TIMESTAMP] ALERT: Disk usage above ${DISK_THRESHOLD}% (${DISK_USAGE}%)" | tee -a "$LOG_FILE"
