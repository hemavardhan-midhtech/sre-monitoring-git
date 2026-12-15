# Automated Server Health Monitoring System — Git practice

Bash and Git learning lab for SRE. This is an isolated practice copy, not production monitoring.

## Setup
```bash
mkdir -p logs reports backups
cp config.example.txt config.txt
printf 'INFO: Application healthy\n' > logs/app.log
```
## Run
```bash
flock -n monitor.lock bash health_monitor.sh
```
Pass a process name if cron is not running. Run individual scripts from the project root. Exit codes: 0 healthy, 1 warning, 2 failed. Runtime files are ignored. Thresholds are illustrative.
