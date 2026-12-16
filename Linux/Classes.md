# 03 · Linux

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../Bash/Classes.md)

**Learning goal** — Check a web host from its operating system to the response sent to a browser.

Classes 22–39 · Lessons completed · Durations rounded by Udemy

## Topics

| Class and topic | Time | Overview |
| --- | --- | --- |
| [22 · Linux in DevOps](#class-22-linux-in-devops) | 6 min | Treat the operating system as the starting point for diagnosis. |
| [23 · Optional replay](#class-23-optional-replay) | 1 min | Use the replay to revisit an unfamiliar step. |
| [24 · Kernel, shell and distribution](#class-24-kernel-shell-and-distribution) | 19 min | Distinguish the kernel from the tools around it. |
| [25 · Linux virtual machine](#class-25-linux-virtual-machine) | 11 min | Confirm the remote session before changing files. |
| [26 · Required course notice](#class-26-required-course-notice) | 1 min | Read the instructor’s notice before the project. |
| [27 · Begin the Nginx project](#class-27-begin-the-nginx-project) | 19 min | Establish a working baseline before replacing the site. |
| [28 · Service control](#class-28-service-control) | 9 min | Check service state and request behavior separately. |
| [29 · File navigation](#class-29-file-navigation) | 20 min | Understand relative and absolute paths. |
| [30 · Filesystem hierarchy](#class-30-filesystem-hierarchy) | 17 min | Use directory conventions to find evidence. |
| [31 · Publish the site](#class-31-publish-the-site) | 25 min | Verify the artifact served to the browser. |
| [32 · Editors, packages and sudo](#class-32-editors-packages-and-sudo) | 35 min | Understand the effect of a change before using elevated privileges. |
| [33 · Permissions and ACLs](#class-33-permissions-and-acls) | 28 min | Check each directory along the path. |
| [34 · Users and groups](#class-34-users-and-groups) | 20 min | Test access using the identity that runs the service. |
| [35 · Archives and compression](#class-35-archives-and-compression) | 19 min | Verify the contents before trusting an archive. |
| [36 · Processes](#class-36-processes) | 20 min | Identify a busy process before deciding how to act. |
| [37 · Network checks](#class-37-network-checks) | 26 min | Follow the connection one layer at a time. |
| [38 · System health](#class-38-system-health) | 19 min | Read load, memory and disk together. |
| [39 · First shell automation](#class-39-first-shell-automation) | 18 min | Make a repeated task predictable. |

## Class 22 Linux in DevOps

*6 min* · [Back to topics](#topics)

**Overview** — Treat the operating system as the starting point for diagnosis. Services depend on processes, files, users and network interfaces. Knowing the host helps you avoid investigating the wrong machine.

**Example** — An alert names a web VM. Running `df -h /` on your laptop measures a different filesystem. Record the host alongside the reading.

**Practice** — Run `hostname`, `whoami` and `pwd` before a troubleshooting session.

## Class 23 Optional replay

*1 min* · [Back to topics](#topics)

**Overview** — Use the replay to revisit an unfamiliar step. This is a course resource. A useful review captures the command you missed and the state the instructor expected afterward.

**Example** — Pause before a service check and predict its output. If your result differs, compare the distribution and service manager first.

**Practice** — Pick one step to reproduce independently and record any difference in your environment.

## Class 24 Kernel, shell and distribution

*19 min* · [Back to topics](#topics)

**Overview** — Distinguish the kernel from the tools around it. The kernel manages resources, the shell interprets commands and a distribution supplies packages and defaults. The service name can vary across distributions.

**Example** — Ubuntu can run Bash or another shell on the same kernel. Changing shell syntax affects the commands you type while the kernel version stays the same.

| Layer | Role | Check |
| --- | --- | --- |
| Kernel | Manages CPU, memory and devices | `uname -sr` |
| Distribution | Packages the OS and tools | `cat /etc/os-release` |
| Shell | Interprets commands | `ps -p $$ -o comm=` |

**Practice** — Compare `uname -sr` with `cat /etc/os-release` on Ubuntu.

## Class 25 Linux virtual machine

*11 min* · [Back to topics](#topics)

**Overview** — Confirm the remote session before changing files. A VM has its own filesystem, network and user accounts. Connecting from WSL changes which machine executes commands in that session.

**Example** — After connecting to a lab VM, `whoami` may show the same user name as your laptop. Pair it with `hostname` to identify where commands run.

**Practice** — Compare `hostname` before and after connecting to an authorized VM. Keep private key files out of Git.

## Class 26 Required course notice

*1 min* · [Back to topics](#topics)

**Overview** — Read the instructor’s notice before the project. The sidebar does not expose the notice text. Treat it as a checkpoint for possible changes to the following exercise.

**Example** — Record any changed download link, prerequisite or command next to the affected project step. Confirm the actual change in the course reading.

**Practice** — Open the reading in Udemy and check its exact instructions before lesson 27.

## Class 27 Begin the Nginx project

*19 min* · [Back to topics](#topics)

**Overview** — Establish a working baseline before replacing the site. Nginx can serve a default page before the React assets are deployed. A baseline makes later configuration and content problems easier to isolate.

**Example** — Save the original page title and HTTP status before publishing. A 200 response with the old title after deployment means the expected page still needs verification.

**Practice** — Check `curl -I http://127.0.0.1/` on the web host. Inspect what page is actually served.

## Class 28 Service control

*9 min* · [Back to topics](#topics)

**Overview** — Check service state and request behavior separately. On a systemd host, service status shows whether the process runs. An active process can still serve an error or the wrong site.

**Example** — An active Nginx process can return 404 for a missing file. Check the configured document root and requested URL.

```mermaid
flowchart TD
    Start{"Nginx active?"} -->|No| Logs["Read startup errors and check configuration"]
    Start -->|Yes| Local{"Local request returns expected page?"}
    Local -->|No| Root["Check port, host header and site root"]
    Local -->|Yes| Remote{"Browser receives the same page?"}
    Remote -->|No| Path["Compare DNS, proxy and browser cache"]
    Remote -->|Yes| Assets["Verify CSS and JavaScript"]
```

**Practice** — Compare `systemctl is-active nginx` with the local HTTP result. In WSL, check `ps -p 1 -o comm=` first.

## Class 29 File navigation

*20 min* · [Back to topics](#topics)

**Overview** — Understand relative and absolute paths. A relative filename is resolved from the current directory. Scheduled jobs and interactive terminals may have different starting directories.

**Example** — From `/var`, the relative path `log` resolves to `/var/log`. From your home directory the same relative path names a different location.

**Practice** — Run `pwd`, `ls -la` and `ls -ld /var/log`. Explain which command depends on the working directory.

## Class 30 Filesystem hierarchy

*17 min* · [Back to topics](#topics)

**Overview** — Use directory conventions to find evidence. Configuration often lives in `/etc`, changing logs in `/var/log` and website files under a configured document root. The active configuration determines the actual paths.

**Example** — For a missing page, read the active site configuration to find its root, check that directory for the file and compare the URL with the access log.

**Practice** — Locate the Nginx configuration, document root and access log on the lab host.

## Class 31 Publish the site

*25 min* · [Back to topics](#topics)

**Overview** — Verify the artifact served to the browser. A deployment can transfer files correctly but leave them one directory too deep. Check that the requested HTML references assets available under the served paths.

**Example** — If a new page references an old JavaScript bundle, inspect the HTML and the exact bundle filename on the server. Check for a stale cached page.

**Practice** — Request the index and one JavaScript file separately. Check the response status and content type.

## Class 32 Editors, packages and sudo

*35 min* · [Back to topics](#topics)

**Overview** — Understand the effect of a change before using elevated privileges. An editor changes files, a package manager tracks installed software and sudo runs authorized commands with another identity.

**Example** — Edit a scratch file first. In Vim, Esc followed by `:wq` saves and exits. For an Nginx configuration change, test the syntax before a reload.

**Practice** — In Vim press Esc, then type `:wq` to save or `:q!` to discard changes. Practice on a scratch file.

## Class 33 Permissions and ACLs

*28 min* · [Back to topics](#topics)

**Overview** — Check each directory along the path. Read, write and execute permissions depend on identity. Traversing a directory requires search permission. An access control list can specify further access.

**Example** — A worker can have read permission on index.html and still receive permission denied if a parent directory blocks traversal.

| Permission | Regular file | Directory |
| --- | --- | --- |
| Read (r) | Read contents | List entry names |
| Write (w) | Modify contents | Create or remove entries with traversal permission |
| Execute (x) | Execute a program | Traverse the directory to reach a known entry |

**Practice** — Compare `ls -ld /var/log` with `getfacl /var/log` if the ACL tools are installed.

## Class 34 Users and groups

*20 min* · [Back to topics](#topics)

**Overview** — Test access using the identity that runs the service. An interactive user and a service account can belong to different groups. A file readable in your terminal may fail under a scheduled job.

**Example** — A file belongs to a web group. Compare the running worker’s groups with the owner and group shown by `ls -l`. An existing process may still have its earlier group list.

**Practice** — Inspect `id` and `groups` and compare file ownership with the intended process account.

## Class 35 Archives and compression

*19 min* · [Back to topics](#topics)

**Overview** — Verify the contents before trusting an archive. An archive groups files and compression reduces storage. A successful archive command does not prove the restored site will work.

**Example** — An archive can open successfully while missing the assets directory. Compare the file list with the deployment manifest before relying on it for rollback.

**Practice** — Inspect a lab archive with `tar -tzf site.tar.gz`. Restore to a separate test location and compare expected files.

## Class 36 Processes

*20 min* · [Back to topics](#topics)

**Overview** — Identify a busy process before deciding how to act. A process ID identifies a running instance. CPU, memory and elapsed time answer different questions. Correlate activity with the symptom.

**Example** — Two processes share a name. Match the PID, owner and start time with the service you are investigating before drawing conclusions from CPU use.

**Practice** — Inspect `ps -eo pid,comm,%cpu --sort=-%cpu` and compare the busiest process with application demand.

## Class 37 Network checks

*26 min* · [Back to topics](#topics)

**Overview** — Follow the connection one layer at a time. Routing, DNS, listening ports and the HTTP response isolate different failure modes. A localhost success leaves the external path untested.

**Example** — A listener bound to `127.0.0.1:8080` accepts local IPv4 requests. A request sent directly to the VM’s network address on that port needs an appropriate listener or proxy.

**Practice** — Use `ip route`, `ss -lnt` and a local HTTP check. Explain where a missing listener breaks the path.

## Class 38 System health

*19 min* · [Back to topics](#topics)

**Overview** — Read load, memory and disk together. Load reflects runnable or blocked work. Available memory estimates capacity for applications. Filesystem usage shows how much storage remains.

**Example** — A busy host with a full root filesystem may fail to write logs. Compare available space and application errors at the same time.

| Symptom | First check | Interpretation |
| --- | --- | --- |
| Slow responses | `uptime` and `nproc` | Compare load with CPU count and baseline |
| Memory pressure | `free -h` | Look at available memory and swap use |
| Writes fail | `df -h /` and `df -i /` | Check both free space and remaining inodes |

**Practice** — Compare `uptime`, `free -h` and `df -h /`. Record a baseline before deciding a value is unusual.

## Class 39 First shell automation

*18 min* · [Back to topics](#topics)

**Overview** — Make a repeated task predictable. A script groups a sequence into a repeatable action. Decide what should happen if the directory already exists or an earlier step fails.

**Example** — A setup script that creates an existing directory with `mkdir -p` can run again. Appending the same cron entry on every run can schedule duplicate jobs.

**Practice** — In a scratch directory run `mkdir -p lab/logs && touch lab/logs/app.log` twice. Verify that the filename is unchanged.

## Check your understanding

Nginx is active but the React app is blank. What should you inspect?

<details>
<summary>Show answer</summary>

Check the served HTML, confirm the active document root and request a referenced JavaScript file. Process state alone cannot verify the page.

</details>

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../Bash/Classes.md)
