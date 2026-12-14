#!/bin/bash
# Author: YOUR_NAME (ROLL_NO)
echo "=== System Report | YOUR_NAME | ROLL_NO | $(date) ==="
echo "CPU: $(lscpu | awk -F: '/Model name/ {gsub(/^ +/,"",$2); print $2}') | Cores: $(nproc)"
echo "Memory (used/total): $(free -h | awk '/Mem:/ {print $3 " / " $2}')"
echo "Top 3 processes by CPU:"
ps aux --sort=-%cpu | head -4
echo "Report generated successfully."
