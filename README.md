# Automated Server Health Monitoring System

**SRE portfolio lab · Linux · Bash · Git · GitHub**

A hands-on monitoring and version-control project: six independent health checks, consolidated reports, scheduled execution, troubleshooting, and a real GitHub feature-branch workflow.

## At a glance

![Verified six-check result](docs/visuals/health-result.svg)

**Actual Bash lab result:** 6 healthy, 0 warnings, 0 failed on 15 December 2026. The graphic is based on the learner's terminal output, not a live dashboard.

[**View execution evidence and troubleshooting**](docs/evidence.md) · [Project notes](docs/project.md)

## How the monitoring system works

![Monitoring architecture](docs/visuals/architecture.svg)

| Check | Tool | SRE purpose |
| --- | --- | --- |
| Disk | `df` | Detect capacity pressure |
| Memory | `free` | Detect memory pressure |
| Process | `pgrep` | Check process presence |
| HTTP | `curl` | Synthetic endpoint check |
| Logs | `grep` | Detect sample application errors |
| Backup | `cp` | Preserve sample configuration |

## Git and GitHub workflow

![Verified Git workflow](docs/visuals/git-history.svg)

| Milestone | Verifiable evidence |
| --- | --- |
| Initial source | [Commit d089e55](https://github.com/hemavardhan-midhtech/sre-monitoring-git/commit/d089e5572bae6c2a8bfc67586026761834bb2df4) |
| Feature A | [PR #1 — merged](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/1) · [diff](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/1/files) |
| Competing feature | [PR #2 — merged](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/2) · [diff](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/2/files) |
| Conflict resolution | [Commit 5d15313](https://github.com/hemavardhan-midhtech/sre-monitoring-git/commit/5d15313eaa330b6b4ebbc32a4c7872f82e6ad0c5) |
| Main branch history | [All commits](https://github.com/hemavardhan-midhtech/sre-monitoring-git/commits/main) · [Branches](https://github.com/hemavardhan-midhtech/sre-monitoring-git/branches) |

The local Git exercise also included release tags and revert. Those milestones are not presented here as published GitHub releases without verification.

## Run the lab

```bash
mkdir -p logs reports backups
cp config.example.txt config.txt
printf 'INFO: Application healthy\n' > logs/app.log
flock -n monitor.lock bash health_monitor.sh
```

Pass a process name if Cron is not running. Run individual scripts from the project root. Exit codes: 0 healthy, 1 warning, 2 failed. See [project notes](docs/project.md) for the Cron example.

## Repository layout

```text
scripts/                Six individual health checks
health_monitor.sh       Master monitoring script
config.example.txt      Safe sample configuration
docs/                   Project notes and execution evidence
docs/visuals/           Architecture and result diagrams
.gitignore              Excludes generated runtime files
```

## Learning outcomes

Infrastructure monitoring, basic observability, failure detection, Bash debugging, scheduled execution, concurrency control, feature branches, pull requests, merge conflicts and change traceability.

**Scope:** Learning environment, not production monitoring. Thresholds are illustrative. Public evidence omits personal machine identifiers and raw runtime data. GitHub operations were assistant-assisted.
