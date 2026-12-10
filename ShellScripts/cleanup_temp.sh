#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-.}"

if [ ! -d "$TARGET_DIR" ]; then
  echo "Error: Directory '$TARGET_DIR' does not exist." >&2
  exit 1
fi

echo "Cleaning Python cache and temp files in: $TARGET_DIR"
find "$TARGET_DIR" -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
find "$TARGET_DIR" -type f \( -name "*.pyc" -o -name "*.tmp" -o -name "*.log" \) -delete 2>/dev/null || true
echo "Cleanup complete."
