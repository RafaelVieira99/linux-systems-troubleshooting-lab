# Fix Network failure

## Remediation
- Restore the resolver file if a backup exists: `sudo mv /etc/resolv.conf.bak /etc/resolv.conf`
- Restart network services or `systemd-resolved` if used
- Verify name resolution: `dig example.com`

## Verification
- `ping -c 4 8.8.8.8`
- `dig example.com`
- Confirm services can reach external hosts

## Prevention
- Use configuration management for resolver files
- Monitor DNS latency and failures
- Avoid manual edits to critical resolver configuration
