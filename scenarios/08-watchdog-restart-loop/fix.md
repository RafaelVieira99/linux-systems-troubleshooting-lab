# Fix Watchdog restart loop

## Remediation
- Inspect service configuration for `Restart=` and `WatchdogSec=`
- Fix the underlying crash or misconfigured service
- Consider adding backoff or disabling watchdog until stable

## Verification
- Confirm the service reaches and remains in `active` state
- Check journal entries for no further repeated failures

## Prevention
- Add health checks and service status monitoring
- Avoid aggressive restart policies for unstable services
