#!/usr/bin/env bash
set -euo pipefail

echo "Breaking DNS by overwriting /etc/resolv.conf (requires sudo)."
echo "Restore your original file after testing."

sudo cp /etc/resolv.conf /etc/resolv.conf.bak
echo "nameserver 127.0.0.1" | sudo tee /etc/resolv.conf >/dev/null

echo "Test with: dig example.com"
echo "Restore with: sudo mv /etc/resolv.conf.bak /etc/resolv.conf"
