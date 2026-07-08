# Troubleshooting Template

## Problem Description
- What is failing?
- What symptoms are visible to users or operators?

## Reproduction
1. Steps to reproduce the failure.
2. Expected failure behavior.
3. Environment details.

## Initial Observations
- What do the first lookups show?
- Which services are impacted?
- Which system metrics are abnormal?

## Investigation Commands
- `systemctl status <service> -l --no-pager`
- `journalctl -u <service> -xe`
- `ps aux --sort=-%cpu | head`
- `ps aux --sort=-%mem | head`
- `df -h`
- `du -sh /var/*`
- `ss -tulpn`
- `ip addr`
- `ip route`
- `ping 8.8.8.8`
- `free -m`

## Observations
- Evidence from logs and commands
- What changed and what is normal vs abnormal

## Root Cause
- What underlying condition caused the failure?
- Why did the system behave this way?

## Fix
- Exact commands or steps used to resolve the issue
- Any service restarts or configuration updates

## Verification
- How to confirm the system is healthy again
- What commands show the issue is gone?

## Prevention
- Recommended hardening, monitoring, or process changes
- How to avoid recurrence
