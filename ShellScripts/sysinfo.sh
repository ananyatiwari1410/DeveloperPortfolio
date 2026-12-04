#!/bin/bash

# Author: Ananya Tiwari
# Roll Number: 2601730122

echo "================================"
echo "     SYSTEM INFORMATION REPORT"
echo "================================"

echo "Date: $(date)"

echo ""
echo "CPU Model:"
lscpu | grep "Model name" | head -1

echo ""
echo "Number of CPU Cores:"
lscpu | grep "^Core(s) per socket"

echo ""
echo "Memory Information:"
free -h | awk '/^Mem:/ {print "Total RAM: " $2; print "Used RAM: " $3}'

echo ""
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
