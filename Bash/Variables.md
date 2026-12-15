# Variables and arguments

[Topic index](README.md) · Lesson 36

A variable gives a setting a name. Assign it before building values that depend on it. Use quotes when reading it so spaces stay together.

~~~bash
server_name="WSL practice host"
server_ip=127.0.0.1
url="http://$server_ip/"
printf '%s checks %s\n' "$server_name" "$url"
~~~

Change `server_ip` and print `"$url"` again. The old URL remains until you repeat the URL assignment.

## Two ways to pass a setting

The [short monitor](server_health.sh) reads environment variables. The expression `${DISK_THRESHOLD:-80}` chooses 80 if the variable is empty or unset. An assignment before a command applies to that command only.

~~~bash
DISK_THRESHOLD=101 bash Bash/server_health.sh
printf 'Exit code: %s\n' "$?"
~~~

Expect an error and code 2. Validation happens before the checks, so this exercise needs no Nginx server.

The [six-check monitor](../Projects/server-health/health_monitor.sh) reads positional arguments. In `bash health_monitor.sh nginx http://127.0.0.1/`, `$1` is the process name and `$2` is the URL. The process defaults to cron when omitted. Run that example from the project folder after [setting up sample data](../Projects/server-health/README.md).
