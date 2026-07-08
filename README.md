# Linux Systems Troubleshooting Lab

A hands-on Linux troubleshooting portfolio project.

This repository contains realistic Linux failure scenarios and documents how to diagnose, reproduce, investigate, fix, and prevent them. The goal is to demonstrate practical Linux debugging skills useful for embedded Linux, production systems, test benches, development machines, and field support.

## Purpose

Embedded and systems engineers often need to debug problems that are not purely code-related:

- a service does not start
- CPU usage is unexpectedly high
- memory usage grows over time
- logs show unclear failures
- disk space disappears
- a process is killed by the system
- network connectivity is unstable
- permissions break a deployment
- a system behaves differently after reboot

This lab documents those problems in a structured, client-ready way.

## Quick Start

1. Pick a scenario in `scenarios/`.
2. Run the scenario `reproduce.sh` script.
3. Follow `diagnose.md` to investigate the failure.
4. Apply `fix.md` and verify recovery.
5. Use `scripts/cleanup.sh` to remove lab artifacts.

## Scenario Index

- [01 CPU spike](scenarios/01-cpu-spike)
- [02 Memory leak](scenarios/02-memory-leak)
- [03 Disk full](scenarios/03-disk-full)
- [04 Broken systemd service](scenarios/04-broken-systemd-service)
- [05 Network failure](scenarios/05-network-failure)
- [06 Permission issue](scenarios/06-permission-issue)
- [07 Port conflict](scenarios/07-port-conflict)
- [08 Watchdog restart loop](scenarios/08-watchdog-restart-loop)

## Skills Demonstrated

- Linux command-line troubleshooting
- systemd service debugging
- log analysis with `journalctl`
- process inspection with `ps`, `top`, `htop`
- memory investigation
- disk usage investigation
- network debugging
- shell scripting
- root-cause analysis
- writing clear fix and prevention reports

## Repository Structure

```text
linux-systems-troubleshooting-lab/
├── scenarios/
├── scripts/
└── docs/
```

## Troubleshooting Method

Each scenario follows the same structure:

- Problem description
- How to reproduce the issue
- Initial symptoms
- Investigation commands
- Observations
- Root cause
- Fix
- Prevention
- Final verification

## Example Investigation Commands

```bash
systemctl status example.service
journalctl -u example.service -xe
ps aux --sort=-%cpu | head
ps aux --sort=-%mem | head
df -h
du -sh /*
ss -tulpn
ip addr
ip route
ping 8.8.8.8
```
