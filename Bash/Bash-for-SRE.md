# How Bash helps an SRE automate checks

[Study map](../README.md) · [Monitoring lab](../Projects/server-health/README.md)

An on-call engineer needs to know which check failed and what to inspect next. The lab runs six checks, keeps the individual results and returns one overall status.

| Check | Signal | First follow-up |
| --- | --- | --- |
| Disk | Root usage at least 80% | Find growing directories and compare earlier readings |
| Memory | Estimated usage at least 80% | Review available memory and process usage over time |
| Process | Expected name missing | Check the service status and recent exits |
| HTTP | Request failure or status other than 200 | Compare the exact endpoint with the expected response |
| Log | Lines containing ERROR | Check timestamps because earlier errors stay in the sample file |
| Backup | Configuration copy failed | Check the source, destination permissions and free space |

## Practice interpreting an alert

From the repository root run `bash Projects/server-health/test.sh`. The [test script](../Projects/server-health/test.sh) creates its own temporary inputs.

| Scenario | Healthy | Warnings | Failed | Monitor exit |
| --- | ---: | ---: | ---: | ---: |
| Normal sample | 6 | 0 | 0 | 0 |
| Error added to log | 5 | 1 | 0 | 1 |
| Same error plus missing config | 4 | 1 | 1 | 2 |

In the last case the backup fails and the log warning remains visible. Restore the sample configuration first, then investigate the log separately. A successful copy still needs a restore test before relying on it for recovery.

**Reliability limit.** If cron stops, no report appears. An independent freshness check can detect a missing report. The current lab has no external alerting service.

Continue with [Git for SRE](../Git/Git-for-SRE.md).
