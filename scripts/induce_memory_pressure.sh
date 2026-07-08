#!/usr/bin/env bash
set -euo pipefail

echo "Creating memory pressure. Stop with Ctrl+C."
echo "This uses /dev/shm; adjust size for your VM."

dd if=/dev/zero of=/dev/shm/mem_pressure.bin bs=100M count=20 status=progress
