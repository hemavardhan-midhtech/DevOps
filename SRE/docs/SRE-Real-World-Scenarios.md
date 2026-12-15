# Incident response practice

[Practice index](README.md#practice-guides) · [Classes 19–26](04-SRE-practices.md)

These are simulated scenarios. For each one, pause after the symptom and describe the user impact, first check, mitigation and proof of recovery.

## 1. Checkout errors after a deployment

**Symptom.** The new version has 60 failures in 1,000 attempts. The old version has 9 in 9,000.

- Compare like traffic. That is **6% versus 0.1%**. Check region, payment method and request mix.
- Pause expansion. If the old version is compatible with current data, route traffic back under the release procedure.
- Verify that orders complete once, payments reconcile and error rates return to baseline. Add a failing-case test before retrying.

## 2. Nginx is running but the site is unavailable

**Symptom.** The process check passes. Users see a 502.

- From the lab host, compare `ss -lnt` with the expected web and upstream ports. Check recent proxy errors and the upstream application logs.
- A 502 indicates that a gateway responded. Test the upstream from the same environment and check for a changed port or unhealthy instance.
- Restore the known working upstream mapping if the change is confirmed. Test the actual hostname and user path from outside the host. A local default page is insufficient.

## 3. Disk warning at exactly 80%

**Symptom.** Two scripts disagree about the same disk reading.

- Compare `df -P /` with the configured limits. The [short script](../../Bash/server_health.sh) uses `-gt`. The [project check](../../Projects/server-health/scripts/disk_check.sh) uses `-ge`.
- Both comparisons behave as written. Agree on the intended policy before changing either script. Check growth and remaining capacity separately.
- Reproduce 79%, 80% and 81% using the [Git mini-project](../../Git/Server-Health-Mini-Project.md). Verify the boundary without filling a disk.

## 4. The scheduled report is missing

**Symptom.** No report has appeared for 15 minutes on a five-minute schedule.

- Check the host clock, WSL uptime, `crontab -l`, cron service, output directory, permissions and lock holder. A missing report gives no evidence of health.
- Compare the last successful timestamp with scheduler logs. If a job is still running, inspect why before retrying.
- Confirm one fresh report per interval over at least two intervals. Add a separate freshness check so silence becomes visible.

## 5. Traffic increases and latency doubles

**Symptom.** Adding app replicas does little to reduce waiting time.

- Compare request rate, slow-request percentiles, database pool wait time and query duration. A shared dependency may limit every replica.
- Reduce optional work or throttle nonessential batch traffic under the service plan. Check that scaling the app will not exhaust database connections.
- Measure completed requests, queue depth and tail latency under comparable demand. Recreate the peak in a load test.

## 6. A healthy response hides a wrong result

**Symptom.** HTTP success stays high while support reports duplicate orders.

- Reconcile unique checkout IDs, stored orders and charges. Measure affected customers independently of HTTP status.
- Limit the affected retry path and involve the payment owner. Preserve transaction evidence and avoid replaying live purchases.
- Test duplicate requests with the same key in a sandbox. Confirm one durable result and track remediation for affected orders.

**Handoff format** — State the affected action, time window, evidence, mitigation, remaining uncertainty, owner and next update time.
