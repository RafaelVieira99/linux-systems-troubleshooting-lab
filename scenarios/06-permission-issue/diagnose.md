# Diagnose Permission issue

## Investigation Commands
- `ls -l` on the impacted path
- `stat <file>`
- `id <user>`
- `groups <user>`

## What to look for
- Incorrect ownership or permissions
- SELinux or AppArmor denials
- Filesystem mount options preventing access

## Likely root cause
The application account lacks read/write/execute permission for a required file or device.
