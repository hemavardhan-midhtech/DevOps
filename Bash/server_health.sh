#!/usr/bin/env bash
# Independent practice example for lectures 35-41. Run on Linux with Bash.
# Optionally set APP_URL, DISK_THRESHOLD and SERVICE before running.
set -u
umask 077
app_url=${APP_URL:-http://127.0.0.1/}
disk_threshold=${DISK_THRESHOLD:-80}
service=${SERVICE:-nginx}
monitor_dirs=(/var/www/html /var/log/nginx /var/log)
failed=0
if ! [[ $disk_threshold =~ ^([0-9]|[1-9][0-9]|100)$ ]]; then
  echo 'DISK_THRESHOLD must be an integer from 0 to 100.' >&2
  exit 2
fi
warn() {
  printf 'WARNING: %s\n' "$1"
  failed=1
}
check_service() {
  local state
  if state=$(systemctl is-active "$service" 2>/dev/null); then
    printf '%s is active\n' "$service"
  else
    warn "$service: ${state:-unknown or systemd unavailable}"
  fi
}
check_disk() {
  local used
  used=$(df --output=pcent / | tail -n 1 | tr -d ' %')
  if ! [[ $used =~ ^[0-9]+$ ]]; then
    warn 'Root filesystem usage unavailable'
  elif [[ "$used" -gt "$disk_threshold" ]]; then
    warn "Root usage $used% exceeds $disk_threshold%"
  else
    printf 'Root usage %s%% is within threshold\n' "$used"
  fi
}
check_dirs() {
  local dir
  for dir in "${monitor_dirs[@]}"; do
    du -sh -- "$dir" || warn "Incomplete size for $dir"
  done
}
check_http() {
  local code
  if code=$(curl -sS --max-time 5 -o /dev/null -w '%{http_code}' "$app_url") &&
    [[ $code == 2[0-9][0-9] ]]; then
    printf 'HTTP %s\n' "$code"
  else
    warn "HTTP status ${code:-unknown}. Check connection or URL."
  fi
}
# Use a fresh private file to preserve previous reports.
report_file=$(mktemp "$HOME/server_health_report.XXXXXX") || exit 2
{
  printf 'Server health | %s | %s\n' "$(hostname)" "$(date -Is)"
  check_service
  check_disk
  free -h || warn 'Memory check failed'
  check_dirs
  check_http
} > "$report_file" 2>&1
printf 'Report saved to %s\n' "$report_file"
exit "$failed"
