# Fix Disk full

## Remediation
- Remove the test file used to fill the disk: `rm -f /var/tmp/disk_fill_test.bin`
- Clean up old logs or temporary files
- If needed, extend the filesystem or free additional space

## Verification
- `df -h` should show available space
- Affected services should start successfully
- No new ENOSPC errors should appear in logs

## Prevention
- Enable log rotation
- Add disk usage alerts
- Use quotas or capacity planning
