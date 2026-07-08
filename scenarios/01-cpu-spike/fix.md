# Fix CPU spike

## Remediation
- Identify the offending process: `ps -eo pid,cmd,%cpu --sort=-%cpu | head`
- Stop or kill the process: `pkill -f 'while :; do :; done'`
- If needed, restart impacted services.

## Verification
- `top` should show normal CPU usage
- `uptime` should show reduced load average
- Application response should recover

## Prevention
- Add limits with systemd `CPUQuota` or `CPUShares`
- Use process supervision and alerting for high CPU
