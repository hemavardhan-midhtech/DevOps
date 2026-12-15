# Cron and troubleshooting

[Topic index](README.md) · Extension from the [WSL monitoring project](../Projects/server-health/README.md)

The lab produced a report with conflicting summaries. Two identical cron entries were present. A separate backup run succeeded. This makes overlap worth testing, but the exact cause remains unconfirmed.

## Reproduce lock contention without editing cron

~~~bash
(
  lock=$(mktemp) || exit 2
  trap 'rm -f "$lock"' EXIT
  exec 9>"$lock"
  flock -n 9 || exit 2
  if flock -n -E 75 "$lock" echo 'Second run started'; then
    echo 'Unexpected overlap'
  else
    printf 'Second run exit: %s\n' "$?"
  fi
  flock -u 9
  flock -n "$lock" echo 'Lock released, next run started'
)
~~~

On Linux with util-linux, expect code 75 and then the release message. The first lock uses descriptor 9. The second command tries to lock the same file without waiting. Choosing 75 for contention distinguishes a skipped run from the monitor’s warning code 1.

## If the report is missing

1. Inspect `crontab -l` for the correct user. Check for duplicate entries. The schedule `*/5 * * * *` means every five minutes.
2. Confirm the host is running and check `pgrep -x cron` on Ubuntu. An inactive WSL environment cannot run the job.
3. Check the working directory and the paths to the script, sample log and configuration file. A scheduled job can have a different environment from an interactive shell.
4. Run `bash -x scripts/backup.sh` from the lab folder with sample data only. Tracing can reveal expanded values.
5. Compare report timestamps over two scheduled intervals. Confirm one report and one backup per run. The original lab verified the locked manual run. The scheduled follow-up is still open.
