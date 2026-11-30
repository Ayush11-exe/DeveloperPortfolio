#!/bin/bash
# Author: Ayush Singh
# Description: Prints a formatted system information report

NAME="AYUSH SINGH"
ROLL="2601730230"

echo "=============================================="
echo " System Report | $NAME | Roll No: $ROLL | $(date)"
echo "=============================================="

echo ""
echo "--- CPU ---"
echo "Model : $(lscpu | grep 'Model name' | sed 's/Model name:[ \t]*//')"
echo "Cores : $(lscpu | grep -E '^CPU\(s\):' | awk '{print $2}')"

echo ""
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2 "\nUsed : " $3}'

echo ""
echo "--- Top 3 Processes by CPU ---"
ps aux --sort=-%cpu | head -4 | awk '{print $1, $2, $3"%", $11}'

echo ""
echo "=============================================="
echo " Report generated successfully."
echo "=============================================="
