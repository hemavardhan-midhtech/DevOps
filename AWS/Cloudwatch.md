# CloudWatch monitoring notes

Metrics show changes over time. Logs explain individual events. Alarms evaluate a metric over one or more periods and can notify a responder through SNS.

## Design exercise for the Bash lab

- Publish one result per scheduled run. Keep the timestamp and error detail in logs instead of using them as metric dimensions.
- Count failed backups separately from HTTP warnings so an operator can tell which check needs attention.
- Track a heartbeat every five minutes. Missing data may indicate that cron or the host stopped.
- Test a missing sample configuration in an isolated copy. Verify that the failed count increases and the next successful run recovers.

The local scripts write files only. This exercise describes a possible AWS extension.
