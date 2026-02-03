# Server Monitoring Project

## What This Does
Monitors server health: CPU, Memory, Disk, Docker, and Kubernetes.

## Files
- health-check.sh - Runs health check and saves log
- cleanup-logs.sh - Removes logs older than 7 days
- logs/ - Stores all health check logs

## How To Use
Run health check:
./health-check.sh

Clean old logs:
./cleanup-logs.sh

## Automate (Optional)
Run health check every 5 minutes:
crontab -e
Add: */5 * * * * /path/to/health-check.sh
