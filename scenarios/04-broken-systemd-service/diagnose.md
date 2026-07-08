# Diagnose Broken systemd service

## Investigation Commands
- `systemctl status lab-demo.service`
- `journalctl -u lab-demo.service -xe`
- `systemctl daemon-reload`
- `systemctl cat lab-demo.service`

## What to look for
- Failed unit status and load failure messages
- ExecStart path errors
- Dependencies not available at startup

## Likely root cause
Unit file misconfiguration or a missing binary referenced by the service.
