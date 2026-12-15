# Conditions and exit codes

[Topic index](README.md) · Lesson 40

Decide what should happen at the exact limit before writing the alert. The two practice scripts intentionally illustrate different comparisons.

~~~bash
limit=80
for used in 79 80 81; do
  if [[ "$used" -ge "$limit" ]]; then
    printf '%s%% warning\n' "$used"
  else
    printf '%s%% healthy\n' "$used"
  fi
done
~~~

| Disk usage | [Short monitor](server_health.sh) with `-gt` | [Lab disk check](../Projects/server-health/scripts/disk_check.sh) with `-ge` |
| --- | --- | --- |
| 79% | Healthy | Healthy |
| 80% | Healthy | Warning |
| 81% | Warning | Warning |

Change `-ge` to `-gt` and repeat. Only the middle result changes. An unreadable measurement should never quietly become zero.

## Read the result

For the six-check lab, 0 means all checks passed, 1 means at least one warning and 2 means a check failed. These meanings are conventions for this lab. Capture `$?` immediately because the next command replaces it.

~~~bash
if bash Projects/server-health/test.sh; then
  echo 'The test suite passed'
else
  rc=$?
  printf 'Test suite exited with %s\n' "$rc"
fi
~~~

A passing suite includes successful tests of warning and failure behavior. It says nothing about the current health of a live server.
