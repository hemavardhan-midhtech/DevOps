#!/bin/bash
export LC_ALL=C
umask 077
cd "$(dirname "$0")" || exit 2
mkdir -p reports || exit 2
timestamp=$(date +%Y%m%d_%H%M%S)_$$
report="reports/health_report_$timestamp.txt"
process="${1:-cron}"
healthy=0
warnings=0
failed=0
run_check() {
    echo ""
    echo "================================"
    echo "$1"
    echo "================================"
    shift
    if bash "$@"; then
        healthy=$((healthy + 1))
        echo "Result: HEALTHY"
    else
        code=$?
        if [ "$code" -eq 1 ]; then
            warnings=$((warnings + 1))
            echo "Result: WARNING"
        else
            failed=$((failed + 1))
            echo "Result: FAILED"
        fi
    fi
}
{
    echo "AUTOMATED SERVER HEALTH REPORT"
    echo "Date: $(date)"
    echo "Hostname: $(hostname)"
    echo "User: $(whoami)"
    run_check "1. DISK MONITORING" scripts/disk_check.sh
    run_check "2. MEMORY MONITORING" scripts/memory_check.sh
    run_check "3. PROCESS MONITORING" scripts/process_check.sh "$process"
    run_check "4. WEBSITE MONITORING" scripts/website_check.sh "${2:-https://example.com}"
    run_check "5. LOG MONITORING" scripts/log_check.sh
    run_check "6. CONFIGURATION BACKUP" scripts/backup.sh
    echo ""
    echo "================================"
    echo "FINAL HEALTH SUMMARY"
    echo "================================"
    echo "Total Checks: 6"
    echo "Healthy: $healthy"
    echo "Warnings: $warnings"
    echo "Failed: $failed"
    if [ "$failed" -gt 0 ]; then
        echo "Overall Status: FAILED"
    elif [ "$warnings" -gt 0 ]; then
        echo "Overall Status: WARNING"
    else
        echo "Overall Status: HEALTHY"
    fi
} > "$report" || exit 2
cat "$report"
echo ""
echo "Report saved to: $report"
if [ "$failed" -gt 0 ]; then exit 2
elif [ "$warnings" -gt 0 ]; then exit 1
else exit 0
fi
