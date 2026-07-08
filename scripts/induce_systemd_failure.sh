#!/usr/bin/env bash
set -euo pipefail

SERVICE_NAME="${1:-lab-demo}"
UNIT_FILE="/etc/systemd/system/${SERVICE_NAME}.service"

echo "Creating a broken systemd unit: ${UNIT_FILE}"
echo "This requires sudo."

sudo bash -c "cat > ${UNIT_FILE} <<'EOF'
[Unit]
Description=Broken demo service
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/nonexistent-binary

[Install]
WantedBy=multi-user.target
EOF"

sudo systemctl daemon-reload
sudo systemctl start "${SERVICE_NAME}" || true
sudo systemctl status "${SERVICE_NAME}" --no-pager
