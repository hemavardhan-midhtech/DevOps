# How Linux helps an SRE investigate an outage

[Study map](../README.md) · [Linux troubleshooting](Troubleshooting.md)

**Scenario.** A user cannot load the React site. The monitor says Nginx is running. Work from the affected service outward and record what each observation establishes.

| Question | Check on the lab host | What to do with the result |
| --- | --- | --- |
| Am I on the right host? | `hostname` and `date -Is` | Match the host and time to the alert |
| Is the service active? | `systemctl is-active nginx` | If systemd is unavailable, inspect processes and listeners directly |
| Is there a listener? | `ss -lnt` | Compare the address and port with the expected endpoint |
| Does HTTP work locally? | `curl -sS -o /dev/null -w '%{http_code}\n' --max-time 5 http://127.0.0.1/` | A 5xx response means an HTTP server replied. Inspect the application and upstream logs |
| Is the host under pressure? | `df -h /`, `free -h` and `uptime` | Compare with earlier readings and the time of the error |
| What changed? | `journalctl -u nginx --since '15 minutes ago'` | Correlate service events with recent configuration or deployment changes |

A local 200 only verifies the endpoint reached by that request. If users still see failures, compare the hostname, path, TLS and routing used by the public request. A default Nginx page can return 200 while the intended virtual host is broken.

**Practice handoff.** Write the affected endpoint, impact, observation time, local status, unresolved question and next check. Omit private host details from public notes.

Continue with [Bash for SRE](../Bash/Bash-for-SRE.md).
