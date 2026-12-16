# Git & GitHub for DevOps

[Course index](../Course/README.md) · [Classes 51–75](Classes.md) · [Previous section](../Bash/README.md) · [Next section](../DevOps-Lifecycle/README.md)

[Learning journal](../README.md) · [Course notes](Course.md#git-and-github) · [Git mini-project](Server-Health-Mini-Project.md)

**What changed, who reviewed it, and how can we verify it?** Follow a disk warning rule from a local edit through two pull requests, then use Git history to investigate the result.

## Study path

| Step | Read | Try it |
| --- | --- | --- |
| 1 | [Git basics](Git-Basics.md) | Use `git status -sb` to identify your branch and local changes. |
| 2 | [Commands and staging](Git-Commands.md) | Compare `git diff` with `git diff --cached` to see what the next commit will contain. |
| 3 | [Branching](Branching.md) | Use `git branch -vv` to check which remote branch each local branch tracks. |
| 4 | [Merge strategies](Merge-Strategies.md) | Inspect the history graph and identify where branches joined. |
| 5 | [GitHub workflows](GitHub-Workflows.md) | Compare the proposed change with the final merged diff. |
| 6 | [Git for SRE](Git-for-SRE.md) | Find the commit that introduced a warning rule and check which revision is deployed. |

**Searchable reference** · [Git commands from beginner to expert](Git_Commands_Color_Enhanced.html) contains 172 examples. Download the HTML file and open it in a browser to search and copy commands.

## Mini-project · Resolve a conflicting threshold

In the [practice repository](https://github.com/hemavardhan-midhtech/sre-monitoring-git), two branches edited the same line. The first pull request changed the baseline for the second.

| Change | Result | Evidence |
| --- | --- | --- |
| First proposal | Raised the disk warning from 80% to 85% | [Merged PR #1](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/1) |
| Competing proposal | Resolved the conflict at 90%, including exactly 90% | [Merged PR #2](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/2) |

### Trace the rule in this repository

Run these read-only commands from the root of a local **DevOps** checkout.

```bash
git grep -n -e 'threshold=' -e '-ge' -- Projects/server-health/scripts/disk_check.sh
git log --oneline -- Projects/server-health/scripts/disk_check.sh
git log -1 -p -- Projects/server-health/scripts/disk_check.sh
```

The [original monitor](../Projects/server-health/scripts/disk_check.sh) uses `threshold=80` and `-ge`, so 80% triggers a warning. The 90% change lives in the separate practice repository. Always confirm which checkout you are inspecting before diagnosing a discrepancy.

[Try the boundary test and local conflict exercise](Server-Health-Mini-Project.md) · [Review the Linux checks](../Linux/README.md)
