# 08 Watchdog restart loop

## Problem
A service repeatedly crashes and restarts under systemd watchdog or restart policy.

## Scenario
This scenario shows how a failing service can enter a restart loop and consume system resources.

## Files
- `reproduce.sh` — triggers the restart loop
- `diagnose.md` — failure analysis and journal inspection
- `fix.md` — remediation and prevention
