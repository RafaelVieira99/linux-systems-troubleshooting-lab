# 02 Memory leak

## Problem
A service gradually consumes memory until the system becomes unstable.

## Scenario
This scenario demonstrates how an application memory leak can trigger the OOM killer and impact other services.

## Files
- `reproduce.sh` — creates memory pressure
- `diagnose.md` — investigation steps and root cause analysis
- `fix.md` — remediation and prevention
