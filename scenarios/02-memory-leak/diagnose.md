# Diagnose Memory leak

## Investigation Commands
- `free -m`
- `vmstat 1 5`
- `top` or `htop`
- `ps aux --sort=-%mem | head`
- `journalctl -k | tail`
- `dmesg | tail`

## What to look for
- Memory usage consistently increasing
- OOM killer events in kernel logs
- Services being killed or restarting unexpectedly

## Likely root cause
Memory exhaustion from a leaking process triggers the OOM killer.
