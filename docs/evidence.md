# Execution evidence

This page separates actual user terminal results, live GitHub evidence, and illustrations.

## 1. Bash monitoring — user terminal, 15 December 2026

![Verified health result](visuals/health-result.svg)

The final command was `flock -n monitor.lock bash health_monitor.sh`. The original screenshot was provided in the learning conversation; this public page reproduces its non-identifying results. It is a transcription, not a raw terminal screenshot.

```text
Date: Tue Dec 15 07:00:18 UTC 2026
Disk Usage: 1%
Disk status: Healthy
Memory Usage: 16%
Memory status: Healthy
cron is running.
Website: https://example.com
HTTP Status Code: 200
Website status: Healthy
Total Error Entries: 0
Log status: Healthy
Backup completed successfully.
Backup: backups/config_20261215_070018.txt

FINAL HEALTH SUMMARY
Total Checks: 6
Healthy: 6
Warnings: 0
Failed: 0
Overall Status: HEALTHY

Report saved to: reports/health_report_20261215_070018.txt
```

### Troubleshooting evidence

| Observed problem | Evidence / action | Outcome |
| --- | --- | --- |
| Cron initially not installed for user | `crontab -l` returned no crontab | Scheduled entry added |
| Duplicate Cron entries | Two identical entries visible | Deduplication advised |
| Overlapping report writes suspected | Conflicting summaries in one report | Locking with `flock` introduced |
| Backup failed in earlier report | `bash -x scripts/backup.sh` returned exit 0 on retest | Final integrated backup succeeded |
| Two sample errors | Log script reported two matching lines | Healthy fixture later produced zero |

Precise earlier backup failure cause was not established. The final locked manual execution was verified. Updated scheduled locking configuration was not independently verified.

## 2. GitHub — live, clickable evidence

![Verified Git history](visuals/git-history.svg)

| Event | Actual evidence |
| --- | --- |
| Initial source commit | [d089e55](https://github.com/hemavardhan-midhtech/sre-monitoring-git/commit/d089e5572bae6c2a8bfc67586026761834bb2df4) |
| Feature A, 85% | [bb10d2f](https://github.com/hemavardhan-midhtech/sre-monitoring-git/commit/bb10d2fc6ba12c4bf39ec30459c3a32d644cacec) |
| PR #1 merged | [Pull request #1](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/1) · [changed files](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/1/files) |
| Competing feature, 90% | [3d441cd](https://github.com/hemavardhan-midhtech/sre-monitoring-git/commit/3d441cd5728785a2fbd56aeba88141f108a96afe) |
| Conflict resolution merge | [5d15313](https://github.com/hemavardhan-midhtech/sre-monitoring-git/commit/5d15313eaa330b6b4ebbc32a4c7872f82e6ad0c5) |
| PR #2 merged | [Pull request #2](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/2) · [changed files](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/2/files) |
| Merge commit on main | [06b88f5](https://github.com/hemavardhan-midhtech/sre-monitoring-git/commit/06b88f559694a3d86f96b9c670b09f2594490cf8) |

**Observed conflict:** PR #2 was initially reported non-mergeable; the two branches changed the same threshold from 80% to 85% and 90%. Both PRs are now merged. At verification, main contains 90%.

## 3. Scope and provenance

The Bash lab was performed by the learner, with guidance. The GitHub replay was assistant-assisted. Earlier local Git lab completed release tags and a revert, but this GitHub snapshot does not establish that those tags or rollback are published. These diagrams are explanatory visualizations, not screenshots or live monitoring. This is a learning project, not production evidence.
