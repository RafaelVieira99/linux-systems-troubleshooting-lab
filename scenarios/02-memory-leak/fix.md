# Fix Memory leak

## Remediation
- Identify the memory-hungry process: `ps aux --sort=-%mem | head`
- Stop or restart the offending process or service
- Remove temporary pressure file if present: `rm -f /dev/shm/mem_pressure.bin`

## Verification
- `free -m` should show available memory recovering
- OOM events should stop
- Services should remain stable

## Prevention
- Configure cgroup or systemd memory limits
- Add monitoring and alerts for memory growth
- Use swap or tune workload sizing
