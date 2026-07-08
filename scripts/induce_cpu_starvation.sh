#!/usr/bin/env bash
set -euo pipefail

echo "Starting CPU starvation (Ctrl+C to stop)..."
echo "This spawns 4 busy loops. Adjust count for your VM size."

for _ in $(seq 1 4); do
  bash -c 'while :; do :; done' &
done

echo "Run: ps -eo pid,cmd,%cpu --sort=-%cpu | head"
echo "To stop: pkill -f 'while :; do :; done'"
