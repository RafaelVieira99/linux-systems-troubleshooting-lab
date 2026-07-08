#!/usr/bin/env bash
set -euo pipefail

bash "$(dirname "$0")/../../scripts/induce_systemd_failure.sh"
