# Diagnose CPU spike

## Investigation Commands
- `top` or `htop`
- `ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head`
- `uptime`
- `vmstat 1 5`

## What to look for
- Process consuming high CPU
- Load average far above number of cores
- Related services slowing or timing out

## Likely root cause
A runaway process or badly looped workload is saturating CPU capacity.
