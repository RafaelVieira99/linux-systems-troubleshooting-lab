# Diagnose Disk full

## Investigation Commands
- `df -h`
- `du -xhd 1 /var`
- `find / -xdev -type f -size +100M 2>/dev/null | sort -h`
- `journalctl -xe`

## What to look for
- Filesystems at or near 100% usage
- Write failures or ENOSPC in logs
- Large log files or runaway data directories

## Likely root cause
A disk is fully consumed by logs, temporary files, or a runaway data generator.
