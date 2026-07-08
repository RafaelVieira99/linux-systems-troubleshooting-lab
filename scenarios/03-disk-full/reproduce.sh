#!/usr/bin/env bash
set -euo pipefail

bash "$(dirname "$0")/../../scripts/induce_disk_fill.sh"
