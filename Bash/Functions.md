# Functions and combined results

[Topic index](README.md) · Lesson 41

A function names a reusable check. Use `local` to keep its temporary values separate. Use `return` to give the caller a status and let the remaining checks run.

~~~bash
check_http_code() {
  local code=$1
  if [[ $code == 2[0-9][0-9] ]]; then
    return 0
  fi
  return 1
}

warnings=0
for code in 200 503 204; do
  if ! check_http_code "$code"; then
    printf 'Investigate HTTP %s\n' "$code"
    warnings=$((warnings + 1))
  fi
done
printf 'Warnings: %s\n' "$warnings"
~~~

Expected output is `Investigate HTTP 503` followed by `Warnings: 1`. The last request succeeds and the earlier warning remains visible.

## Read the project code

1. In [server_health.sh](server_health.sh), find `warn`. It changes the shared failure flag so a later success cannot erase a warning.
2. In [health_monitor.sh](../Projects/server-health/health_monitor.sh), find `run_check`. It takes a label, shifts it off the argument list and passes the remaining arguments to Bash.
3. Compare HTTP rules. The short monitor accepts any 2xx response. The [lab website check](../Projects/server-health/scripts/website_check.sh) expects 200. Decide which response the target endpoint promises before changing either check.
