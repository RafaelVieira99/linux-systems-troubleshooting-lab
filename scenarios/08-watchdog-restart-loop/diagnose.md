# Diagnose Watchdog restart loop

## Investigation Commands
- `journalctl -u <service> -xe`
- `systemctl status <service>`
- `systemctl show <service> --property=Restart`
- `systemctl show <service> --property=WatchdogSec`

## What to look for
- Service repeatedly entering failed state
- Crash exit codes and timeouts
- Whether watchdog or Restart= settings are masking the failure

## Likely root cause
A service process fails quickly and systemd keeps restarting it.
