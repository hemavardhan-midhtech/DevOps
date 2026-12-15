# Reports and redirection

[Topic index](README.md) · Lesson 39

A report should still show why a check failed when nobody was watching the terminal.

~~~bash
(
  umask 077
  report=$(mktemp) || exit 2
  {
    printf 'Started %s\n' "$(date -Is)"
    printf 'Warning: sample error\n' >&2
  } > "$report" 2>&1
  printf 'Saved to %s\n' "$report"
  cat "$report"
)
~~~

Expect the timestamp and warning in the same file. Parentheses keep the permission setting local to this exercise.

| Operator | Effect |
| --- | --- |
| `>` | Write standard output, replacing existing contents |
| `>>` | Append standard output |
| `2>` | Redirect standard error |
| `2>&1` | Send standard error to the current destination of standard output |

Order matters. In `> "$report" 2>&1`, output goes to the file first, then errors follow it. Reversing the order can leave errors on the terminal.

The [short monitor](server_health.sh) uses a fresh private file under the home directory. Read it locally and share a sanitized summary. Reports may contain hostnames and internal paths.
