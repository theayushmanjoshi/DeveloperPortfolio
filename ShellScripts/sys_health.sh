#!/usr/bin/env bash
set -euo pipefail

echo "=== System Health Report ==="
echo "Host:     $(hostname)"
echo "Uptime:   $(uptime -p)"
echo "Memory:   $(free -h | awk '/^Mem:/ {print $3 " used / " $2 " total"}')"
echo "Root Disk:$(df -h / | awk 'NR==2 {print $3 " used / " $2 " total (" $5 ")"}')"
