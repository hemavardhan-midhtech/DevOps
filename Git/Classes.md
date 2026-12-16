# 05 · Git and GitHub

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../DevOps-Lifecycle/Classes.md)

**Learning goal** — Trace a change through staging, review, conflict resolution and verification.

Classes 51–75 · Lessons completed · Durations rounded by Udemy

## Class 51 Git workflow overview

*7 min* · **A change should be easy to inspect and explain.**

Working files, staged content and committed history represent different states. A remote repository adds a place to share the history.

**Practice** — Run `git status -sb` in a checkout. Identify the branch before editing.

## Class 52 Optional Git replay

*1 min* · **Use the replay to compare Git states.**

The replay is a supplemental resource. Pause around a change and predict what the next status check will show.

**Practice** — Record a question about staging or branches and compare your output with the demonstration.

## Class 53 Version control

*6 min* · **A commit records a project snapshot.**

Git connects each commit to its parent history. A reference such as a branch name lets you find a particular line of work.

**Practice** — Inspect `git log -3 --oneline` and identify the latest three changes.

## Class 54 Why teams use Git

*7 min* · **Use history to investigate behavior.**

When a check changes unexpectedly, a file’s patch history can reveal when a comparison changed. Verify which revision is actually running as a separate step.

**Practice** — Find the change that introduced the disk warning rule and read its commit message.

## Class 55 Git installation

*4 min* · **Verify the executable in the shell you will use.**

Different terminals can resolve different Git installations and configuration files. A working editor integration does not establish that a shell can find Git.

**Practice** — Run `git --version` and `command -v git` inside Ubuntu.

## Class 56 Repository structure

*7 min* · **Know where the repository begins.**

A local checkout has a working tree and Git metadata. Commands can run from subdirectories, but the path to a script depends on the working directory.

**Practice** — Run `git rev-parse --show-toplevel` and compare it with `pwd`.

## Class 57 Initialize a repository

*9 min* · **Create an isolated workspace for experiments.**

Initialization creates Git metadata and an initial branch. The first commit establishes the first saved snapshot.

**Practice** — In a new scratch folder run `git init -b main` and inspect `git status` before adding files.

## Class 58 Author identity

*14 min* · **Distinguish the author from the account used to push.**

The configured author name and email become commit metadata. Credentials determine whether the remote accepts the push.

**Practice** — Inspect `git config --get user.name` and `git config --get user.email` locally. Use a privacy-safe address for public work.

## Class 59 Adding files

*4 min* · **Decide which files should enter history.**

Source code and sample configuration are useful to others. Generated reports, credentials and local configuration can contain private data.

**Practice** — Inspect the monitor’s .gitignore and explain why a report stays local.

## Class 60 Status

*9 min* · **Read the change list before staging.**

Short status uses two columns for staged and working changes. A file can have both if you edit it again after staging.

**Practice** — Run `git status --short`. A pair of question marks identifies an untracked path.

## Class 61 Staging

*4 min* · **Stage a coherent change.**

Git records the content selected at staging time. Later edits remain outside the pending commit until staged again.

**Practice** — In the scratch project stage a sample file and compare `git diff` with `git diff --cached`.

## Class 62 Committing

*5 min* · **Describe the behavior the change protects.**

A commit records the staged snapshot. A specific message helps a reviewer understand why the change matters.

**Practice** — After reviewing the staged diff, commit your sample and inspect `git show --stat HEAD`.

## Class 63 History

*9 min* · **Limit history to the file under investigation.**

A project-wide log can hide a small operational change. A path filter narrows the history and a patch shows the changed lines.

**Practice** — Run `git log -1 -p -- Projects/server-health/scripts/disk_check.sh` in this repository.

## Class 64 Branches

*8 min* · **Work on a change without advancing main.**

A branch points to a commit and moves as you add work. Two branches can change the same rule independently.

**Practice** — Draw the shared starting point of the two threshold proposals in the Git lab.

## Class 65 Switching branches

*10 min* · **Check the working tree before changing context.**

Git can carry compatible uncommitted edits into another branch. Save unrelated work before switching. The switch command focuses on branches.

**Practice** — In a clean practice checkout compare `git branch --show-current` before and after `git switch main`.

## Class 66 Merging

*5 min* · **Resolve conflicts by deciding what the result should do.**

Git can combine independent changes automatically. Competing edits to the same line can require a human decision followed by a test.

**Practice** — Explain why the practice repo warns at 90% while the original monitor still uses 80%.

## Class 67 GitHub introduction

*6 min* · **A remote host makes work reviewable.**

Git records history locally. GitHub lets people inspect that history, propose changes and discuss decisions together.

**Practice** — Find the main branch and the two merged pull requests in the separate monitoring repository.

## Class 68 GitHub features

*8 min* · **Use the right record for each question.**

An issue describes work, a branch contains changes, a pull request records review and an automated check reports a result.

**Practice** — Follow one merged pull request to its diff. Identify the precise line that changed.

## Class 69 Account setup

*9 min* · **Check what collaborators can see.**

A GitHub profile, a local Git identity and a repository permission are separate settings. Review the public information before sharing.

**Practice** — Inspect a commit you authored and confirm it links to the intended account.

## Class 70 Authentication

*3 min* · **Use an approved credential for the remote protocol.**

HTTPS and SSH use different access methods. A valid credential still requires repository permission. Never put a secret into a committed remote URL.

**Practice** — Inspect `git remote -v` privately. Identify the protocol and avoid posting credential-bearing output.

## Class 71 Linking a remote

*10 min* · **Verify the destination before pushing.**

A remote name such as origin is a local alias for a repository address. Tracking configuration pairs a local branch with an upstream branch.

**Practice** — Use `git branch -vv` to identify the current tracking relationship.

## Class 72 Synchronizing changes

*6 min* · **Fetch first when you want to inspect incoming work.**

Fetching updates remote-tracking references. Pulling also integrates changes into the current branch. A fast-forward-only pull stops on divergence.

**Practice** — After an authorized fetch, compare `git log --oneline HEAD..origin/main` with the current branch history.

## Class 73 Pushing commits

*4 min* · **Publish only the intended branch.**

A push sends committed changes to the remote. Untracked files and unstaged edits remain local. Review what the outgoing commits include.

**Practice** — Check `git status -sb` and `git log --oneline origin/main..HEAD` before publishing a practice branch.

## Class 74 Cloning

*4 min* · **Use a fresh checkout to test reproducibility.**

Cloning brings remote history into a local working copy. Ignored secrets and runtime files should be absent. Setup instructions should explain how to create safe examples.

**Practice** — Check whether a new reader can run the offline monitoring tests using the README alone.

## Class 75 Pull requests

*2 min* · **Explain the reason, test and risk of a change.**

A pull request compares a proposed branch with a base branch. Review the changed files, validation and any conflict resolution before merging.

**Practice** — Read PR 2 in the monitoring project. Explain how testing 89%, 90% and 91% verifies the boundary.

## Check your understanding

Why do the two repositories warn at different percentages?

<details>
<summary>Show answer</summary>

The 90% rule was merged in the practice repository. The original six-check monitor keeps its 80% threshold. Check the remote, branch and version before comparing results.

</details>

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../DevOps-Lifecycle/Classes.md)
