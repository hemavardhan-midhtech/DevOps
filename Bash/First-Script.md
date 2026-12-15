# Write and run a first health check

[Topic index](README.md) · Lesson 35

Start with two read-only checks. Paste this block into Bash. It creates a script in a temporary directory and prints a short report.

~~~bash
lab=$(mktemp -d)
cat > "$lab/check.sh" <<'SCRIPT'
#!/usr/bin/env bash
printf 'Host: %s\n' "$(hostname)"
df -h /
free -h
SCRIPT
bash -n "$lab/check.sh" && bash "$lab/check.sh"
~~~

The quoted delimiter keeps `$(hostname)` in the file until the script runs. The first line selects Bash when the operating system executes the script directly. The `&&` operator runs the second command only if the syntax check succeeds.

## Compare the ways to run it

| Command | What happens |
| --- | --- |
| `bash -n "$lab/check.sh"` | Parses the script without executing its checks |
| `bash "$lab/check.sh"` | Bash reads the file directly |
| `chmod u+x "$lab/check.sh"` followed by `"$lab/check.sh"` | Gives the owner execute permission, then uses the first line to select the interpreter |

Open [server_health.sh](server_health.sh). Find the service check and HTTP check. A process can be active while its web page returns a 500 error. Both observations belong in the report.
