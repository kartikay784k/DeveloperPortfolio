#!/bin/bash
# Author: kartikay

echo "=========================================="
echo "Name: kartikay | Roll No: 2601730226"
echo "Date: $(date)"
echo "=========================================="

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(nproc)
echo "CPU: $CPU_MODEL ($CPU_CORES cores)"

free -h | awk '/^Mem:/ {print "Memory: Total " $2 " | Used " $3}'

echo "Top 3 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo "=========================================="
echo "Report generated successfully."
