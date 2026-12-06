#!/bin/bash
# Author: YOUR NAME
# Description: Prints a formatted system information report

NAME="SHIVANSH RAJ SINGH"
ROLL="2601410077"

echo "=============================================="
echo " System Report | $NAME | $ROLL | $(date)"
echo "=============================================="

echo ""
echo "--- CPU ---"
echo "Model : $(lscpu | grep 'Model name' | sed 's/Model name:[[:space:]]*//')"
echo "Cores : $(nproc)"

echo ""
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2; print "Used : " $3}'

echo ""
echo "--- Top 3 Processes by CPU ---"
ps aux | sort -nrk 3,3 | head -3 | awk '{print $11 " (CPU: " $3 "%)"}'

echo ""
echo "=============================================="
echo "Report generated successfully."
echo "=============================================="
