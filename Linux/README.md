# Linux for DevOps

[Course index](../Course/README.md) · [Classes 22–39](Classes.md) · [Previous section](../Essentials/README.md) · [Next section](../Bash/README.md)

[Learning journal](../README.md) · [Course notes](../Sessions.md#linux) · [Illustrated Linux guide (PDF)](docs/Linux-for-DevOps.pdf)

**A website is unavailable. Where do you start?** Use the checks below to identify the host, inspect its resources and trace a request from the listening port to the application.

## Study path

| Step | Read | What to practice |
| --- | --- | --- |
| 1 | [Linux basics](Linux-Basics.md) | Identify the kernel, shell and host you are working on. |
| 2 | [Filesystem](File-System.md) | Locate configuration under `/etc` and logs under `/var/log`. |
| 3 | [Command reference](Linux-Commands.md) | Navigate directories, inspect files and filter output. |
| 4 | [Users and permissions](User-Management.md) | Compare your account and groups with a file’s owner and permissions. |
| 5 | [Networking](Networking.md) | Identify the route, listening port and expected service. |
| 6 | [Troubleshooting](Troubleshooting.md) | Collect evidence before changing or restarting anything. |

## First exercise · Check the host

Run these read-only commands in Ubuntu, WSL or an authorized Linux lab. In WSL, the results describe the local Linux environment unless you have connected to another host.

```bash
hostname
whoami
pwd
uptime
df -h /
free -h
ss -lnt
```

| Question | Where to look | What to check next |
| --- | --- | --- |
| Am I on the intended server? | Hostname, account and working directory | Confirm the environment before interpreting the readings. |
| Is storage running low? | The `Use%` column for the root filesystem | Check which directories are growing and whether the app uses another mount. |
| Is memory under pressure? | The `available` column in `free -h` | Compare several samples with application latency. |
| Can the web service accept a connection? | The local address and port in `ss -lnt` | Check whether the service listens on the expected interface. |

### If a web server is running locally

For a lab site configured on HTTP port 80, request the home page with a five-second timeout.

```bash
curl -sS --max-time 5 -o /dev/null -w 'HTTP %{http_code}\n' http://127.0.0.1/
```

- **200** means the local path responded. If users still report a problem, check the public hostname, TLS and the affected page.
- **502** means a gateway responded. Inspect the upstream service and proxy logs.
- **000** means curl received no HTTP status. Read the error message and check the listener. A fresh WSL installation may have no web server running.

## From manual checks to monitoring

1. [Linux for Bash](Linux-for-Bash.md) shows how to extract disk usage and validate the reading.
2. [Linux for SRE](Linux-for-SRE.md) walks through a website outage.
3. [Server health monitoring](../Projects/server-health/README.md) combines six checks in one report.
4. [Lab postmortem](../SRE/docs/Incident-Postmortem.md) explains why a successful manual run still needs a separate scheduling check.

[Continue to Bash](../Bash/README.md) · [Trace a change with Git](../Git/README.md)
