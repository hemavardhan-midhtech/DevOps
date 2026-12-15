# Lab postmortem · Conflicting health reports

[Practice index](README.md#practice-guides) · [Original project report](../../Projects/server-health/docs/Automated_Server_Health_Monitoring_System.pdf) · [Lab instructions](../../Projects/server-health/README.md)

**December 15, 2026 · Ubuntu on WSL · Manual recovery verified · Scheduled verification open**

## Impact and detection

A monitoring report contained conflicting summaries. One indicated a failed configuration backup. A reader could not reliably tell whether that run produced a usable copy. The issue was detected by inspecting the file. This was a local exercise with sample data. Customer impact and data loss were not established.

## Timeline

| UTC | IST | Evidence |
| --- | --- | --- |
| 06:50:02 | 12:20:02 | Report filename timestamp. The file showed both 4 healthy / 1 warning / 1 failed and a partial 5 healthy / 1 warning / 0 failed summary. |
| 06:57:14 | 12:27:14 | The backup ran separately with Bash tracing and completed successfully. |
| 07:00:18 | 12:30:18 | A locked manual run produced a fresh report and backup. All six checks passed. |

These timestamps describe observations. They do not establish outage duration.

## What the evidence supports

- **Confirmed.** Two identical cron entries existed. The original scripts used filenames with one-second resolution. The two sample log errors were intentional.
- **Plausible explanation.** Concurrent processes could have opened the same file and mixed their output. The lab did not capture process-level evidence proving overlap.
- **Still unknown.** The original backup failure was never reproduced in isolation. A later successful copy cannot explain the earlier failure.

## Response and follow-up

The sample errors were cleared for the healthy test. The monitor was run manually with `flock -n monitor.lock bash health_monitor.sh`. The repository version also includes process IDs in output filenames.

| Follow-up | Proposed owner | Acceptance check | Status |
| --- | --- | --- | --- |
| Verify one locked schedule | Lab operator | One matching cron entry and exactly one report and backup in each of two intervals | Open |
| Check contention | Lab operator | Second invocation using the same lock skips while the first holds it | [Practice exercise](../../Bash/Cron-and-Troubleshooting.md) |
| Exercise a failed backup | Test maintainer | Missing sample config yields one failure and overall exit 2 | Covered by [offline tests](../../Projects/server-health/test.sh) |
| Detect missing reports | Monitoring owner | A deliberately missed interval in a test environment produces an independent freshness signal | Proposed |

**Lesson.** A successful manual run demonstrates that the checks can pass together. Scheduled operation needs separate evidence. Keep the original failure marked unresolved until evidence explains it.

## Reusable review outline

For the next incident, record the affected action, scope, detection method, timestamped observations, immediate mitigation, known and suspected causes, recovery evidence and follow-up owners. Give each action an observable completion condition.
