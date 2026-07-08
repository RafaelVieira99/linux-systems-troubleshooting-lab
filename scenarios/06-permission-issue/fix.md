# Fix Permission issue

## Remediation
- Correct ownership: `chown`
- Correct permissions: `chmod`
- Add the service user to the required group

## Verification
- Confirm the service can now read/write the resource
- Re-run the failing application step

## Prevention
- Use least-privilege access control
- Document required permissions for deployment
