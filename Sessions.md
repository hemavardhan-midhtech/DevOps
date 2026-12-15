# Course notes through Bash

[Course map](README.md) · [Continue to Git](Git/Course.md)

These are practice prompts for the 36 videos in sections 1–3. Items 9, 12, 14, 17 and 33 are readings. The numbering follows the player and skips separate quizzes and activities.

## Essentials

[Networking notes, diagram and lab](Essentials/docs/Networking-and-Tools.pdf)

| Lesson | Practice |
| --- | --- |
| 1 | Check which tools and accounts the first project needs before creating cloud resources. |
| 2 | Keep each lab command beside the result it should produce. |
| 3 | Describe an issue with the expected result, actual output and a minimal example. Remove secrets first. |
| 4 | Trace a browser request from the client through DNS and the network to the server. |
| 5 | Map the web, application and database tiers. Record the port each service listens on. |
| 6 | Compare name resolution with HTTP availability using `getent hosts example.com` and `curl -I https://example.com`. |
| 7 | Open a project folder in VS Code and compare the explorer with `pwd` in the terminal. |
| 8 | Ask for an explanation of a failing command and verify the flags with the local manual. |
| 10 | Check the selected provider before using an AI coding tool. Keep keys outside the repository. |
| 11 | For missing sensor data, compare the last event at the device, API and storage layer. |

## Linux

[Linux notes, diagram and lab](Linux/docs/Linux-for-DevOps.pdf)

| Lesson | Practice |
| --- | --- |
| 13 | Use `uname -sr` to identify the kernel on the host. |
| 15 | Compare `cat /etc/os-release` with `echo "$SHELL"` to distinguish distribution and login shell. |
| 16 | After connecting to the EC2 lab VM, confirm the host and account with `hostname` and `whoami`. |
| 18 | Request the Nginx landing page locally with `curl -I http://127.0.0.1/`. |
| 19 | Compare `systemctl is-active nginx` with the HTTP response. A running service can still return an error. |
| 20 | Use `pwd`, `ls -la` and `cd ..` to trace paths. |
| 21 | Find the active site root in the Nginx configuration and locate the access and error logs. |
| 22 | Copy a test page to a staging folder and compare its checksum before publishing. |
| 23 | In Vim, press Esc then type `:wq` to save and quit. Use `:q!` to discard edits. |
| 24 | Compare `ls -l` with `getfacl` to explain effective file access. |
| 25 | Use `id` and `groups` to inspect membership. |
| 26 | List an archive with `tar -tzf site.tar.gz` before extracting it. |
| 27 | Use `ps -eo pid,comm,%cpu --sort=-%cpu \| head` to inspect busy processes. |
| 28 | Check `ip route`, DNS and `ss -lnt` before blaming the web application. |
| 29 | Compare `uptime`, `free -h` and `df -h /` to separate load, RAM and disk pressure. |
| 30 | Run `mkdir -p lab/logs && touch lab/logs/app.log` twice. Verify the second run creates no duplicate file. |

## Bash

[Bash notes, diagram and lab](Bash/docs/Bash-Scripting.pdf)

| Lesson | Practice |
| --- | --- |
| 31 | Choose Bash explicitly when a script depends on arrays. |
| 32 | Confirm the shell with `bash --version`. |
| 34 | In Ubuntu on WSL, inspect `ps -p 1 -o comm=` before relying on systemd. |
| 35 | Run `bash -n Bash/server_health.sh` from the repository root to check syntax. |
| 36 | Change a threshold for one run with `DISK_THRESHOLD=90 bash Bash/server_health.sh`. |
| 37 | Keep the monitored paths in one array. |
| 38 | Iterate over quoted array elements so spaces in paths survive. |
| 39 | Use a fresh report file for each run and capture both output streams. |
| 40 | Compare disk usage to the configured limit. The short script warns above the limit. The six-check lab warns at or above 80%. |
| 41 | Separate service, disk, directory and HTTP checks into functions. |

Run the [short script](Bash/server_health.sh) on a Linux Nginx host. Read the report at the printed path. A missing service or directory produces a warning. For a repeatable offline exercise, run `bash Projects/server-health/test.sh`.
