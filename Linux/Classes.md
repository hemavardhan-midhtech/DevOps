# 03 · Linux

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../Bash/Classes.md)

**Learning goal** — Check a web host from its operating system to the response sent to a browser.

Classes 22–39 · Lessons completed · Durations rounded by Udemy

## Class 22 Linux in DevOps

*6 min* · **Treat the operating system as the starting point for diagnosis.**

Services depend on processes, files, users and network interfaces. Knowing the host helps you avoid investigating the wrong machine.

**Practice** — Run `hostname`, `whoami` and `pwd` before a troubleshooting session.

## Class 23 Optional replay

*1 min* · **Use the replay to revisit an unfamiliar step.**

This is a course resource. A useful review captures the command you missed and the state the instructor expected afterward.

**Practice** — Pick one step to reproduce independently and record any difference in your environment.

## Class 24 Kernel, shell and distribution

*19 min* · **Distinguish the kernel from the tools around it.**

The kernel manages resources, the shell interprets commands and a distribution supplies packages and defaults. The service name can vary across distributions.

**Practice** — Compare `uname -sr` with `cat /etc/os-release` on Ubuntu.

## Class 25 Linux virtual machine

*11 min* · **Confirm the remote session before changing files.**

A VM has its own filesystem, network and user accounts. Connecting from WSL changes which machine executes commands in that session.

**Practice** — Compare `hostname` before and after connecting to an authorized VM. Keep private key files out of Git.

## Class 26 Required course notice

*1 min* · **Read the instructor’s notice before the project.**

The sidebar does not expose the notice text. Treat it as a checkpoint for possible changes to the following exercise.

**Practice** — Open the reading in Udemy and check its exact instructions before lesson 27.

## Class 27 Begin the Nginx project

*19 min* · **Establish a working baseline before replacing the site.**

Nginx can serve a default page before the React assets are deployed. A baseline makes later configuration and content problems easier to isolate.

**Practice** — Check `curl -I http://127.0.0.1/` on the web host. Inspect what page is actually served.

## Class 28 Service control

*9 min* · **Check service state and request behavior separately.**

On a systemd host, service status shows whether the process runs. An active process can still serve an error or the wrong site.

**Practice** — Compare `systemctl is-active nginx` with the local HTTP result. In WSL, check `ps -p 1 -o comm=` first.

## Class 29 File navigation

*20 min* · **Understand relative and absolute paths.**

A relative filename is resolved from the current directory. Scheduled jobs and interactive terminals may have different starting directories.

**Practice** — Run `pwd`, `ls -la` and `ls -ld /var/log`. Explain which command depends on the working directory.

## Class 30 Filesystem hierarchy

*17 min* · **Use directory conventions to find evidence.**

Configuration often lives in `/etc`, changing logs in `/var/log` and website files under a configured document root. The active configuration determines the actual paths.

**Practice** — Locate the Nginx configuration, document root and access log on the lab host.

## Class 31 Publish the site

*25 min* · **Verify the artifact served to the browser.**

A deployment can transfer files correctly but leave them one directory too deep. Check that the requested HTML references assets available under the served paths.

**Practice** — Request the index and one JavaScript file separately. Check the response status and content type.

## Class 32 Editors, packages and sudo

*35 min* · **Understand the effect of a change before using elevated privileges.**

An editor changes files, a package manager tracks installed software and sudo runs authorized commands with another identity.

**Practice** — In Vim press Esc, then type `:wq` to save or `:q!` to discard changes. Practice on a scratch file.

## Class 33 Permissions and ACLs

*28 min* · **Check each directory along the path.**

Read, write and execute permissions depend on identity. Traversing a directory requires search permission. An access control list can specify further access.

**Practice** — Compare `ls -ld /var/log` with `getfacl /var/log` if the ACL tools are installed.

## Class 34 Users and groups

*20 min* · **Test access using the identity that runs the service.**

An interactive user and a service account can belong to different groups. A file readable in your terminal may fail under a scheduled job.

**Practice** — Inspect `id` and `groups` and compare file ownership with the intended process account.

## Class 35 Archives and compression

*19 min* · **Verify the contents before trusting an archive.**

An archive groups files and compression reduces storage. A successful archive command does not prove the restored site will work.

**Practice** — Inspect a lab archive with `tar -tzf site.tar.gz`. Restore to a separate test location and compare expected files.

## Class 36 Processes

*20 min* · **Identify a busy process before deciding how to act.**

A process ID identifies a running instance. CPU, memory and elapsed time answer different questions. Correlate activity with the symptom.

**Practice** — Inspect `ps -eo pid,comm,%cpu --sort=-%cpu` and compare the busiest process with application demand.

## Class 37 Network checks

*26 min* · **Follow the connection one layer at a time.**

Routing, DNS, listening ports and the HTTP response isolate different failure modes. A localhost success leaves the external path untested.

**Practice** — Use `ip route`, `ss -lnt` and a local HTTP check. Explain where a missing listener breaks the path.

## Class 38 System health

*19 min* · **Read load, memory and disk together.**

Load reflects runnable or blocked work. Available memory estimates capacity for applications. Filesystem usage shows how much storage remains.

**Practice** — Compare `uptime`, `free -h` and `df -h /`. Record a baseline before deciding a value is unusual.

## Class 39 First shell automation

*18 min* · **Make a repeated task predictable.**

A script groups a sequence into a repeatable action. Decide what should happen if the directory already exists or an earlier step fails.

**Practice** — In a scratch directory run `mkdir -p lab/logs && touch lab/logs/app.log` twice. Verify that the filename is unchanged.

## Check your understanding

Nginx is active but the React app is blank. What should you inspect?

<details>
<summary>Show answer</summary>

Check the served HTML, confirm the active document root and request a referenced JavaScript file. Process state alone cannot verify the page.

</details>

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../Bash/Classes.md)
