# Tools and SRE responsibilities

[Practice index](README.md#practice-guides) · [The SRE role](05-The-SRE-role.md)

**Start with the decision you need to make.** The first table uses the existing project. The second gives examples for further study. It makes no claim that these platforms were deployed in this lab.

## Tools in the local project

| Responsibility | Tool or command | Evidence and limitation |
| --- | --- | --- |
| Inspect storage | `df -P /` | Root filesystem usage. Check other mounts separately. |
| Inspect memory | `free -m` | Available memory at one instant. Collect history to identify a trend. |
| Check a process | `pgrep -x cron` | A matching process exists. Check report timestamps to verify jobs ran. |
| Probe a web service | `curl` with a timeout | Status and connectivity for one URL. Verify the business result separately. |
| Inspect logs | `grep -ic ERROR logs/app.log` | Counts matching lines across the sample file. Old errors persist. |
| Schedule and serialize work | cron and `flock` | A schedule starts work. A shared lock prevents simultaneous cooperating runs. |
| Check backup contents | `cmp` | Confirms the two files match in the test. A full recovery exercise goes further. |
| Investigate a change | `git log -p -- Projects/server-health/scripts/disk_check.sh` | Shows code history. Check the deployed revision before attributing an incident. |

## Examples for a larger service

| Responsibility | Example tools | Question to answer |
| --- | --- | --- |
| Metrics and dashboards | Prometheus, Grafana | Which version has a higher request failure rate? |
| Centralized logs | Loki, Splunk | Which error pattern began with the rollout? |
| Distributed tracing | OpenTelemetry, Jaeger | Which dependency accounts for the extra latency? |
| Alert routing | Alertmanager, PagerDuty | Who can act now and which runbook should they use? |
| Release automation | GitHub Actions, Jenkins | Did the tested revision pass every required check? |
| Deployment reconciliation | Argo CD, Kubernetes | Does the running workload match the intended version? |
| Infrastructure changes | Terraform | Which resource changes does the proposed plan contain? |

## Practice handoff

A dashboard shows slow purchases. Check latency by version, inspect traces for the slow dependency and correlate logs with its errors. Compare release history with the first symptom. After mitigation, verify completed purchases and report any remaining uncertainty.

[Try the incidents](SRE-Real-World-Scenarios.md) · [Review the monitoring project](../../Projects/server-health/README.md)
