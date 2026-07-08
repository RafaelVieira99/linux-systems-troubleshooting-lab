# Fix Port conflict

## Remediation
- Stop the process occupying the port
- Change the service configuration to an available port
- Reserve the expected port for the service

## Verification
- Confirm the service starts successfully
- `ss -tulpn | grep <port>` shows the correct process

## Prevention
- Document service port requirements
- Use service discovery or dynamic port assignment where appropriate
