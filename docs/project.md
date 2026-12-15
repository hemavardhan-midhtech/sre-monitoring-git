# SRE Git workflow lab

The original Bash lab achieved six healthy checks, zero warnings and zero failures on 15 December 2026. Earlier duplicate Cron entries led to suspected concurrent report writes; deduplication and `flock` were introduced. The original backup failure's precise cause was not confirmed.

This public repository excludes actual runtime logs, host details and backups. The separate local Git lab tested Bash syntax (7/7), a merge conflict, revert and tags; integrated testing in the isolated environment returned five healthy, one warning (external HTTP unavailable), zero failed. A separate local HTTP test returned 200. GitHub workflow is a separate replay of that lab; commit IDs differ. No claim of production deployment.

## Cron example
Use `crontab -e` and replace `/absolute/project/path` with your path. Keep only one monitoring entry.
```cron
*/5 * * * * /usr/bin/flock -n /absolute/project/path/monitor.lock /bin/bash /absolute/project/path/health_monitor.sh >> /absolute/project/path/logs/scheduler.log 2>&1
```

## Workflow
Baseline disk threshold 80%; feature A 85%; competing feature B 90%; resolve conflict, then restore 85% via a rollback commit. These thresholds are illustrative. Local bundle contains original release tags v1.0.0 and v1.0.1.
