# 04 Broken systemd service

## Problem
A systemd service fails to start because its unit is misconfigured or points to a missing executable.

## Scenario
This involves a broken service unit that prevents the application from launching after daemon reload.

## Files
- `reproduce.sh` — creates a failing systemd unit
- `diagnose.md` — failure analysis and journal inspection
- `fix.md` — restore working unit and verify startup
