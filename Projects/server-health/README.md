# Automated server health monitoring

I built this lab on Ubuntu under WSL. One Bash script checks root disk usage, memory, a process, HTTP status and application errors, then backs up a sample configuration. This version reconstructs the lab from my project notes and adds isolated tests.

## Project documentation

[Project report (PDF)](docs/Automated_Server_Health_Monitoring_System.pdf) · [Editable report (Word)](docs/Automated_Server_Health_Monitoring_System.docx)

The 11-page report covers the original Ubuntu/WSL setup, six checks, duplicate cron entries, backup troubleshooting and final manual run. Terminal excerpts replace screenshots to keep machine identifiers private. Use the scripts in this folder for the latest implementation and offline tests.

## Try it

Use Linux with Bash, GNU coreutils, procps, grep, awk, curl and util-linux. From this folder, run `bash test.sh` for an offline test. It simulates system readings and HTTP responses in a temporary directory. It checks the backup contents and tests healthy, warning and failed runs.

For a live run in a fresh checkout, use sample data only. The default probe contacts example.com and expects HTTP 200. Pass a process name and a local URL to check another service.

```bash
mkdir -p logs
printf 'PORT=8080\n' > config.txt
printf 'INFO started\n' > logs/app.log
flock -n monitor.lock bash health_monitor.sh
# Alternative for a local Nginx server
flock -n monitor.lock bash health_monitor.sh nginx http://127.0.0.1/
```

| Exit | Meaning | Example |
| --- | --- | --- |
| 0 | All six passed | Configuration copied and all probes healthy |
| 1 | Warning | Disk or memory at least 80%, missing process, HTTP other than 200 or ERROR in log |
| 2 | Failed check | Missing configuration or unreadable log |

Read the summary in `reports/` and compare the copy in `backups/` with the input. Failures take priority over warnings. The log check scans the entire sample file, so earlier errors keep triggering warnings. Reports and backups accumulate until cleaned up. Keep real configuration, logs and host details out of Git.

## What went wrong on December 15

Two identical cron entries were present. An early report contained conflicting summaries and a backup failure. Running `bash -x scripts/backup.sh` separately succeeded. Overlapping runs could explain the mixed output, but the cause was never confirmed. I cleared the deliberate errors from the test fixture and ran the monitor manually with a lock. The result was 6 healthy, 0 warnings and 0 failures.

For optional scheduling, use `pwd` to find the absolute project path. Replace the example path below and keep only one monitor entry in `crontab -e`.

```cron
*/5 * * * * cd /absolute/path/to/server-health && /usr/bin/flock -n monitor.lock /bin/bash health_monitor.sh
```

Check `crontab -l` and compare report times after two intervals while WSL and cron are running. The final locked schedule still needs verification. The lock skips a new run if the previous one is still running.
