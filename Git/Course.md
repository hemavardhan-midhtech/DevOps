# From a local change to a release

[Course map](../README.md) · [Daily log](../DAILY.md)

## Git and GitHub

[Git commands from beginner to expert](Git_Commands_Color_Enhanced.html) · 172 examples for Linux, WSL and Git Bash. Download the HTML file from GitHub and open it in your browser to search and copy commands.

[Classes 51–75](Classes.md) · Lessons completed. The practice exercises below use the current lesson numbers.

| Lessons | What to practice | How to check |
| --- | --- | --- |
| 51–54 | Explain why version control helps recover a known working version. | Find the last change to a specific file. |
| 55–58 | Install Git, initialize a disposable repo and inspect the local author identity. | Run `git --version`, `git status` and `git config user.email`. |
| 59–63 | Create a file, inspect status, stage it, commit it and read the history. | Compare `git diff`, `git diff --cached` and `git log -1 --stat`. |
| 64–66 | Create a branch, switch back and merge the change. | Use `git log --graph --oneline --all`. |
| 67–70 | Review account setup and authentication. | Distinguish the push account from the commit author. |
| 71–74 | Link a remote, synchronize branches, push and clone. | Check `git remote -v` and `git branch -vv`. |
| 75 | Open a pull request for a practice change. | Check the base branch, files changed and test results. |

### Git mini-project

Both [PR #1](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/1) and [PR #2](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/2) merged in the [practice repository](https://github.com/hemavardhan-midhtech/sre-monitoring-git). Review the [conflict resolution and test results](Server-Health-Mini-Project.md), then try the optional boundary exercise on the original monitor.

### Lesson 63 exercise

Run these read-only commands from this repository. Identify the commit that introduced the monitor and inspect its changes.

```bash
git log --oneline -- Projects/server-health/health_monitor.sh
git log -1 -p -- Projects/server-health/health_monitor.sh
git log --oneline -- README.md
```

The first command limits history to one script. The second adds its latest patch. The README history also includes changes to the study plan. Record one difference in the daily log.

## DevOps lifecycle

**Completed** · [Section 6 notes and diagrams, lessons 76–88](../DevOps-Lifecycle/README.md). The exercises below use the server monitor as a practice example.

| Lessons | Review | Apply it to the lab |
| --- | --- | --- |
| 76–79 | Software development lifecycle and feedback delays | Describe the duplicate report problem and define a way to reproduce it. |
| 80–82 | Agile, Scrum, sprint goals and review | Set a small goal of one report per scheduled interval. |
| 83–84 | Jira profile, project and backlog | Write a ticket with acceptance criteria covering two intervals and an overlapping run. |
| 85 | Development and operations responsibilities | Document who investigates a failed backup and what evidence to collect. |
| 86 | Continuous integration | Run Bash syntax checks and the offline tests for each proposed change. |
| 87 | Continuous delivery | Keep a tested revision ready for an approved release. |
| 88 | Continuous deployment | Explain what would need to pass before automatically releasing a change. |

**Practice task** — Start a second run while the first holds the lock in a disposable lab. Confirm the second process skips execution and creates no extra report. Record the outcome before closing the ticket.
