#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-/var/tmp}"
TARGET_FILE="${TARGET_DIR}/disk_fill_test.bin"

echo "Filling disk in ${TARGET_DIR}..."
echo "Stop with Ctrl+C, then delete ${TARGET_FILE} to recover space."

dd if=/dev/zero of="${TARGET_FILE}" bs=50M status=progress
