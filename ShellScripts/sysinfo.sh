#!/bin/bash
# Author: Prabhat Gupta
# Description: Generates a formatted system information report.

echo "=========================================="
echo "System Information Report"
echo "Name: Prabhat Gupta | Roll No: 2601730364"
echo "Date: $(date)"
echo "=========================================="

echo -e "\n--- CPU Information ---"
CPU_MODEL=$(lscpu | grep "Model name:" | sed 's/Model name:\s*//')
CPU_CORES=$(nproc)
echo "Model: $CPU_MODEL"
echo "Cores: $CPU_CORES"

echo -e "\n--- Memory Usage ---"
free -h | awk '/^Mem:/ {print "Total: " $2 " | Used: " $3}'

echo -e "\n--- Top 3 Processes by CPU ---"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo -e "\n=========================================="
echo "Report generated successfully."
