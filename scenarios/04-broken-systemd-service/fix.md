# Fix Broken systemd service

## Remediation
- Inspect the unit file: `sudo systemctl cat lab-demo.service`
- Correct the broken `ExecStart` path or remove the faulty service
- Reload systemd: `sudo systemctl daemon-reload`
- Start the service again: `sudo systemctl start lab-demo.service`

## Verification
- `sudo systemctl status lab-demo.service --no-pager`
- `sudo journalctl -u lab-demo.service -n 20 --no-pager`
- Confirm the service state is `active`

## Prevention
- Validate unit files before deployment
- Use test environments for service changes
- Monitor service startup failures with alerts
