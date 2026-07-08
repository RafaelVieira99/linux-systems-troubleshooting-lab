# Diagnose Network failure

## Investigation Commands
- `ping -c 4 8.8.8.8`
- `dig example.com`
- `resolvectl status`
- `ss -tulpn`

## What to look for
- DNS resolution failures
- Incorrect resolver entries in `/etc/resolv.conf`
- No route to external network or blocked DNS traffic

## Likely root cause
Broken DNS configuration or resolver misconfiguration.
