#!/bin/bash

LOGFILE="$1"

if [ ! -f "$LOGFILE" ]; then
  echo "Error: File not found."
  exit 1
fi

echo "===== LogInsight Report ====="
echo ""

echo "Total Requests:"
wc -l < "$LOGFILE"
echo ""

echo "Error Requests:"
grep -E " 4[0-9][0-9]| 5[0-9][0-9]" "$LOGFILE"
echo ""

echo "IP Address and Status Codes:"
awk '{print $1 " -> " $5}' "$LOGFILE"
echo ""

echo "Most Frequent Visitors:"
awk '{print $1}' "$LOGFILE" | sort | uniq -c | sort -nr
echo ""

echo "===== End of Report ====="
