# Diagnose Port conflict

## Investigation Commands
- `ss -tulpn | grep <port>`
- `netstat -tulpn | grep <port>`
- `lsof -i :<port>`

## What to look for
- Which process is bound to the required port
- Whether the service is configured for the wrong port
- Whether the port is reserved by another application

## Likely root cause
A second process is listening on the same port needed by the target service.
