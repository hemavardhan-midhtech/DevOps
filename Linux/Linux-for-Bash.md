# How Linux helps you write Bash scripts

[Study map](../README.md) · [Bash lessons](../Bash/README.md)

Linux exposes files, processes and resource usage. Bash lets you read those signals, make decisions and repeat a check consistently.

| Linux skill | Manual command | How the monitor uses it |
| --- | --- | --- |
| Filesystem | `pwd` and `ls -ld logs` | Locate data before opening a relative path |
| Users and permissions | `id` and `ls -l config.txt` | Explain why one account can read the configuration and another cannot |
| Processes | `pgrep -x cron` | Use the command result to branch on process presence |
| Storage | `df -P /` | Extract the root filesystem percentage |
| Memory | `free -m` | Estimate pressure from total and available memory |
| Networking | `curl -I --max-time 5 http://127.0.0.1/` | Bound the time spent waiting for a local HTTP response |

## Turn a Linux command into a Bash check

~~~bash
df -P /
used=$(df -P / | awk 'NR == 2 {print $5}' | tr -d '%')
if [[ $used =~ ^[0-9]+$ ]]; then
  printf 'Root usage is %s%%\n' "$used"
else
  echo 'Could not read root usage' >&2
fi
~~~

Compare the printed number with the Use% column. `awk` selects the fifth field on the second line. `tr` strips the percent sign. The condition verifies that a number was captured before using it.

**Common mistake.** A script that reads `logs/app.log` may work in a project terminal and fail under cron. See how the [monitor](../Projects/server-health/health_monitor.sh) changes to its own directory before opening files.

Continue with [Linux for SRE](Linux-for-SRE.md).
