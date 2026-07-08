#!/usr/bin/env bash
set -euo pipefail

OUT_FILE="system_info_$(date +%Y%m%d_%H%M%S).txt"

echo "Collecting system information to ${OUT_FILE}..."
{
  echo "=== Host ==="
  hostname
  uname -a
  echo
  echo "=== Uptime ==="
  uptime
  echo
  echo "=== Memory ==="
  free -m
  echo
  echo "=== Disk Usage ==="
  df -h
  echo
  echo "=== Top Disk Consumers ==="
  du -xhd 1 /var 2>/dev/null || true
  echo
  echo "=== Process Snapshot ==="
  ps aux --sort=-%cpu | head -20
  echo
  echo "=== Network ==="
  ip addr
  ip route
  ss -tulpn 2>/dev/null || true
  echo
  echo "=== Systemd Services ==="
  systemctl list-units --failed
  echo
  echo "=== Recent journal entries ==="
  journalctl -n 50 --no-pager
} > "$OUT_FILE"

echo "Collected system information in $OUT_FILE"
