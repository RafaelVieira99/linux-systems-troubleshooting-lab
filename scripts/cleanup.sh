#!/usr/bin/env bash
set -euo pipefail

echo "Cleaning up common lab artifacts..."

if sudo test -f /etc/resolv.conf.bak; then
  echo "Restoring /etc/resolv.conf from backup"
  sudo mv /etc/resolv.conf.bak /etc/resolv.conf
fi

if test -f /var/tmp/disk_fill_test.bin; then
  echo "Removing disk fill file"
  rm -f /var/tmp/disk_fill_test.bin
fi

if test -f /dev/shm/mem_pressure.bin; then
  echo "Removing memory pressure file"
  rm -f /dev/shm/mem_pressure.bin
fi

echo "Stopping busy-loop processes"
pkill -f 'while :; do :; done' || true

echo "Cleanup complete. Verify with df, free, and systemctl status."