# 05 Network failure

## Problem
Outbound network resolution fails, causing service timeouts and failed external calls.

## Scenario
This scenario breaks DNS resolution and demonstrates network troubleshooting with `dig`, `ping`, and `resolvectl`.

## Files
- `reproduce.sh` — corrupts DNS configuration
- `diagnose.md` — network investigation and root cause
- `fix.md` — restore networking and verify resolution
