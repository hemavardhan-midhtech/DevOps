# Daily practice log

## 2026-12-15

- Started the [Git mini-project](Git/Server-Health-Mini-Project.md). First goal: verify the monitor’s disk warning boundary on a feature branch.
- Completed [sections 1–3](Sessions.md) through lesson 41, covering Essentials, Linux and Bash, and worked on [Git](Git/Course.md). Lesson 54 covers how to inspect the history of a change.
- Completed the [server monitoring lab](Projects/server-health/README.md) in Ubuntu on WSL. I found duplicate cron entries and traced the backup separately. The locked manual run passed all six checks.
- Follow up by checking the locked schedule across two intervals. Continue Git practice, then review the DevOps lifecycle.

## 2026-12-14

- Reviewed DevOps fundamentals, Linux and shell scripting. The [lesson index](Sessions.md) connects the topics to practical commands. [View the topic guides](README.md#completed-topics).
- Completed the separate course [SRE – The Big Picture](SRE/docs/README.md). [Revision PDF](SRE/docs/SRE-The-Big-Picture-Notes.pdf)

## How I record each study day

Add the date, lesson numbers, a change or test, its observed result and the next step above. Update the review column in the [course map](README.md) when a section changes. Keep private data and raw logs out of commits.

From an up-to-date checkout, inspect the changes and stage only the files worked on. Adapt the example message to the actual work.

```bash
git status -sb
git diff
git add DAILY.md
git diff --cached
git commit -m "Document the Git history exercise and its result"
git push origin HEAD
git log -1 --oneline
```

If working on a practice branch, open a pull request and merge after review. Save the resulting commit link with the day's update.
