# Course notes through Bash

[Course map](README.md) · [Continue to Git](Git/Course.md)

[Current class directory](Course/README.md) · Practice prompts for the 36 videos in sections 2–4. Readings 18, 21, 23, 26 and 42 appear in the class guides. Quizzes and activities are omitted.

## Essentials

[Networking notes, diagram and lab](Essentials/docs/Networking-and-Tools.pdf)

| Lesson | Practice |
| --- | --- |
| 10 | Check which tools and accounts the first project needs before creating cloud resources. |
| 11 | Keep each lab command beside the result it should produce. |
| 12 | Describe an issue with the expected result, actual output and a minimal example. Remove secrets first. |
| 13 | Trace a browser request from the client through DNS and the network to the server. |
| 14 | Map the web, application and database tiers. Record the port each service listens on. |
| 15 | Compare name resolution with HTTP availability using `getent hosts example.com` and `curl -I https://example.com`. |
| 16 | Open a project folder in VS Code and compare the explorer with `pwd` in the terminal. |
| 17 | Ask for an explanation of a failing command and verify the flags with the local manual. |
| 19 | Check the selected provider before using an AI coding tool. Keep keys outside the repository. |
| 20 | For missing sensor data, compare the last event at the device, API and storage layer. |

## Linux

[Linux notes, diagram and lab](Linux/docs/Linux-for-DevOps.pdf)

| Lesson | Practice |
| --- | --- |
| 22 | Use `uname -sr` to identify the kernel on the host. |
| 24 | Compare `cat /etc/os-release` with `echo "$SHELL"` to distinguish distribution and login shell. |
| 25 | After connecting to the EC2 lab VM, confirm the host and account with `hostname` and `whoami`. |
| 27 | Request the Nginx landing page locally with `curl -I http://127.0.0.1/`. |
| 28 | Compare `systemctl is-active nginx` with the HTTP response. A running service can still return an error. |
| 29 | Use `pwd`, `ls -la` and `cd ..` to trace paths. |
| 30 | Find the active site root in the Nginx configuration and locate the access and error logs. |
| 31 | Copy a test page to a staging folder and compare its checksum before publishing. |
| 32 | In Vim, press Esc then type `:wq` to save and quit. Use `:q!` to discard edits. |
| 33 | Compare `ls -l` with `getfacl` to explain effective file access. |
| 34 | Use `id` and `groups` to inspect membership. |
| 35 | List an archive with `tar -tzf site.tar.gz` before extracting it. |
| 36 | Use `ps -eo pid,comm,%cpu --sort=-%cpu \| head` to inspect busy processes. |
| 37 | Check `ip route`, DNS and `ss -lnt` before blaming the web application. |
| 38 | Compare `uptime`, `free -h` and `df -h /` to separate load, RAM and disk pressure. |
| 39 | Run `mkdir -p lab/logs && touch lab/logs/app.log` twice. Verify the second run creates no duplicate file. |

## Bash

[Bash notes, diagram and lab](Bash/docs/Bash-Scripting.pdf)

| Lesson | Practice |
| --- | --- |
| 40 | Choose Bash explicitly when a script depends on arrays. |
| 41 | Confirm the shell with `bash --version`. |
| 43 | In Ubuntu on WSL, inspect `ps -p 1 -o comm=` before relying on systemd. |
| 44 | Run `bash -n Bash/server_health.sh` from the repository root to check syntax. |
| 45 | Change a threshold for one run with `DISK_THRESHOLD=90 bash Bash/server_health.sh`. |
| 46 | Keep the monitored paths in one array. |
| 47 | Iterate over quoted array elements so spaces in paths survive. |
| 48 | Use a fresh report file for each run and capture both output streams. |
| 49 | Compare disk usage to the configured limit. The short script warns above the limit. The six-check lab warns at or above 80%. |
| 50 | Separate service, disk, directory and HTTP checks into functions. |

Run the [short script](Bash/server_health.sh) on a Linux Nginx host. Read the report at the printed path. A missing service or directory produces a warning. For a repeatable offline exercise, run `bash Projects/server-health/test.sh`.
