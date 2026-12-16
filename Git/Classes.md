# 05 · Git and GitHub

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../DevOps-Lifecycle/Classes.md)

**Learning goal** — Trace a change through staging, review, conflict resolution and verification.

Classes 51–75 · Lessons completed · Durations rounded by Udemy

## Topics

| Class and topic | Time | Overview |
| --- | --- | --- |
| [51 · Git workflow overview](#class-51-git-workflow-overview) | 7 min | A change should be easy to inspect and explain. |
| [52 · Optional Git replay](#class-52-optional-git-replay) | 1 min | Use the replay to compare Git states. |
| [53 · Version control](#class-53-version-control) | 6 min | A commit records a project snapshot. |
| [54 · Why teams use Git](#class-54-why-teams-use-git) | 7 min | Use history to investigate behavior. |
| [55 · Git installation](#class-55-git-installation) | 4 min | Verify the executable in the shell you will use. |
| [56 · Repository structure](#class-56-repository-structure) | 7 min | Know where the repository begins. |
| [57 · Initialize a repository](#class-57-initialize-a-repository) | 9 min | Create an isolated workspace for experiments. |
| [58 · Author identity](#class-58-author-identity) | 14 min | Distinguish the author from the account used to push. |
| [59 · Adding files](#class-59-adding-files) | 4 min | Decide which files should enter history. |
| [60 · Status](#class-60-status) | 9 min | Read the change list before staging. |
| [61 · Staging](#class-61-staging) | 4 min | Stage a coherent change. |
| [62 · Committing](#class-62-committing) | 5 min | Describe the behavior the change protects. |
| [63 · History](#class-63-history) | 9 min | Limit history to the file under investigation. |
| [64 · Branches](#class-64-branches) | 8 min | Work on a change without advancing main. |
| [65 · Switching branches](#class-65-switching-branches) | 10 min | Check the working tree before changing context. |
| [66 · Merging](#class-66-merging) | 5 min | Resolve conflicts by deciding what the result should do. |
| [67 · GitHub introduction](#class-67-github-introduction) | 6 min | A remote host makes work reviewable. |
| [68 · GitHub features](#class-68-github-features) | 8 min | Use the right record for each question. |
| [69 · Account setup](#class-69-account-setup) | 9 min | Check what collaborators can see. |
| [70 · Authentication](#class-70-authentication) | 3 min | Use an approved credential for the remote protocol. |
| [71 · Linking a remote](#class-71-linking-a-remote) | 10 min | Verify the destination before pushing. |
| [72 · Synchronizing changes](#class-72-synchronizing-changes) | 6 min | Fetch first when you want to inspect incoming work. |
| [73 · Pushing commits](#class-73-pushing-commits) | 4 min | Publish only the intended branch. |
| [74 · Cloning](#class-74-cloning) | 4 min | Use a fresh checkout to test reproducibility. |
| [75 · Pull requests](#class-75-pull-requests) | 2 min | Explain the reason, test and risk of a change. |

## Class 51 Git workflow overview

*7 min* · [Back to topics](#topics)

**Overview** — A change should be easy to inspect and explain. Working files, staged content and committed history represent different states. A remote repository adds a place to share the history.

**Example** — For a threshold change, keep the rule and its boundary tests in one reviewable change. Put unrelated formatting edits in a separate commit.

**Practice** — Run `git status -sb` in a checkout. Identify the branch before editing.

## Class 52 Optional Git replay

*1 min* · [Back to topics](#topics)

**Overview** — Use the replay to compare Git states. The replay is a supplemental resource. Pause around a change and predict what the next status check will show.

**Example** — Pause after staging a script, edit it again and predict where the second edit will appear in the two diff views.

**Practice** — Record a question about staging or branches and compare your output with the demonstration.

## Class 53 Version control

*6 min* · [Back to topics](#topics)

**Overview** — A commit records a project snapshot. Git connects each commit to its parent history. A reference such as a branch name lets you find a particular line of work.

**Example** — A commit captures the staged version of the monitor. An edit made after staging stays local until staged again.

**Practice** — Inspect `git log -3 --oneline` and identify the latest three changes.

## Class 54 Why teams use Git

*7 min* · [Back to topics](#topics)

**Overview** — Use history to investigate behavior. When a check changes unexpectedly, a file’s patch history can reveal when a comparison changed. Verify which revision is actually running as a separate step.

**Example** — If warnings changed after a release, compare the deployed revision with its predecessor and locate the commit that changed the comparison.

**Practice** — Find the change that introduced the disk warning rule and read its commit message.

## Class 55 Git installation

*4 min* · [Back to topics](#topics)

**Overview** — Verify the executable in the shell you will use. Different terminals can resolve different Git installations and configuration files. A working editor integration does not establish that a shell can find Git.

**Example** — A Git installation available in PowerShell may differ from the one in Ubuntu. Compare `git --version` in both terminals.

**Practice** — Run `git --version` and `command -v git` inside Ubuntu.

## Class 56 Repository structure

*7 min* · [Back to topics](#topics)

**Overview** — Know where the repository begins. A local checkout has a working tree and Git metadata. Commands can run from subdirectories, but the path to a script depends on the working directory.

**Example** — From a nested scripts folder, `git rev-parse --show-toplevel` prints the repository root. Use it to locate the correct README.

**Practice** — Run `git rev-parse --show-toplevel` and compare it with `pwd`.

## Class 57 Initialize a repository

*9 min* · [Back to topics](#topics)

**Overview** — Create an isolated workspace for experiments. Initialization creates Git metadata and an initial branch. The first commit establishes the first saved snapshot.

**Example** — In a new empty practice folder, `git init -b main` starts a repository. The first commit will give the branch its initial history.

**Practice** — In a new scratch folder run `git init -b main` and inspect `git status` before adding files.

## Class 58 Author identity

*14 min* · [Back to topics](#topics)

**Overview** — Distinguish the author from the account used to push. The configured author name and email become commit metadata. Credentials determine whether the remote accepts the push.

**Example** — An author name appears in a commit. The account authenticated to GitHub controls whether the push is accepted. Check both when attribution looks wrong.

**Practice** — Inspect `git config --get user.name` and `git config --get user.email` locally. Use a privacy-safe address for public work.

## Class 59 Adding files

*4 min* · [Back to topics](#topics)

**Overview** — Decide which files should enter history. Source code and sample configuration are useful to others. Generated reports, credentials and local configuration can contain private data.

**Example** — Track a sample configuration containing placeholders. Keep real environment files and generated health reports outside the commit.

**Practice** — Inspect the monitor’s .gitignore and explain why a report stays local.

## Class 60 Status

*9 min* · [Back to topics](#topics)

**Overview** — Read the change list before staging. Short status uses two columns for staged and working changes. A file can have both if you edit it again after staging.

**Example** — In short status output, `??` marks an untracked path. Review whether it belongs in the project before adding it.

**Practice** — Run `git status --short`. A pair of question marks identifies an untracked path.

## Class 61 Staging

*4 min* · [Back to topics](#topics)

**Overview** — Stage a coherent change. Git records the content selected at staging time. Later edits remain outside the pending commit until staged again.

**Example** — Stage only the threshold edit with `git add -p`. Review the staged patch to make sure an unrelated URL change stayed out.

| Question | Command | What you see |
| --- | --- | --- |
| Which paths changed? | `git status --short` | Staged, unstaged and untracked paths |
| What still needs staging? | `git diff` | Unstaged tracked changes |
| What will the next normal commit include? | `git diff --staged` | Staged changes relative to HEAD |
| What did I commit? | `git show --stat HEAD` | Latest commit and summary of files |

**Practice** — In the scratch project stage a sample file and compare `git diff` with `git diff --cached`.

## Class 62 Committing

*5 min* · [Back to topics](#topics)

**Overview** — Describe the behavior the change protects. A commit records the staged snapshot. A specific message helps a reviewer understand why the change matters.

**Example** — A message such as “Warn when disk use reaches 90%” explains the intended behavior at equality and helps a future reviewer find the change.

**Practice** — After reviewing the staged diff, commit your sample and inspect `git show --stat HEAD`.

## Class 63 History

*9 min* · [Back to topics](#topics)

**Overview** — Limit history to the file under investigation. A project-wide log can hide a small operational change. A path filter narrows the history and a patch shows the changed lines.

**Example** — Run `git log -p -- scripts/disk_check.sh` from the monitoring project root to see the patches that changed the comparison.

**Practice** — Run `git log -1 -p -- Projects/server-health/scripts/disk_check.sh` in this repository.

## Class 64 Branches

*8 min* · [Back to topics](#topics)

**Overview** — Work on a change without advancing main. A branch points to a commit and moves as you add work. Two branches can change the same rule independently.

**Example** — Starting a feature branch lets its commits advance independently while the main branch stays at its original commit.

**Practice** — Draw the shared starting point of the two threshold proposals in the Git lab.

## Class 65 Switching branches

*10 min* · [Back to topics](#topics)

**Overview** — Check the working tree before changing context. Git can carry compatible uncommitted edits into another branch. Save unrelated work before switching. The switch command focuses on branches.

**Example** — An unstaged edit can follow you to another branch if Git can carry it safely. Check `git status` before and after switching.

**Practice** — In a clean practice checkout compare `git branch --show-current` before and after `git switch main`.

## Class 66 Merging

*5 min* · [Back to topics](#topics)

**Overview** — Resolve conflicts by deciding what the result should do. Git can combine independent changes automatically. Competing edits to the same line can require a human decision followed by a test.

**Example** — Two branches set different warning limits. Agree on the final value, remove conflict markers and test just below, at and above the chosen limit.

```mermaid
flowchart TD
    Main["Shared starting commit"] --> A["Branch A · 85%"]
    Main --> B["Branch B · 90%"]
    A --> Merge["Resolve the same-line conflict"]
    B --> Merge
    Merge --> T{"89 healthy, 90 and 91 warn?"}
    T -->|No| Fix["Review comparison and fixtures"]
    Fix --> T
    T -->|Yes| PR["Record the resolution for review"]
```

**Practice** — Explain why the practice repo warns at 90% while the original monitor still uses 80%.

## Class 67 GitHub introduction

*6 min* · [Back to topics](#topics)

**Overview** — A remote host makes work reviewable. Git records history locally. GitHub lets people inspect that history, propose changes and discuss decisions together.

**Example** — A local commit becomes available for remote review once the relevant branch is pushed to a repository collaborators can access.

**Practice** — Find the main branch and the two merged pull requests in the separate monitoring repository.

## Class 68 GitHub features

*8 min* · [Back to topics](#topics)

**Overview** — Use the right record for each question. An issue describes work, a branch contains changes, a pull request records review and an automated check reports a result.

**Example** — Use an issue to explain the noisy alarm, a pull request to discuss the fix and a check run to report the test outcome.

**Practice** — Follow one merged pull request to its diff. Identify the precise line that changed.

## Class 69 Account setup

*9 min* · [Back to topics](#topics)

**Overview** — Check what collaborators can see. A GitHub profile, a local Git identity and a repository permission are separate settings. Review the public information before sharing.

**Example** — Check the email shown in commit history and the visibility of the practice repository before sharing its link.

**Practice** — Inspect a commit you authored and confirm it links to the intended account.

## Class 70 Authentication

*3 min* · [Back to topics](#topics)

**Overview** — Use an approved credential for the remote protocol. HTTPS and SSH use different access methods. A valid credential still requires repository permission. Never put a secret into a committed remote URL.

**Example** — An HTTPS remote uses an HTTPS credential flow. A configured SSH key applies to an SSH remote. Match the method to the remote URL.

**Practice** — Inspect `git remote -v` privately. Identify the protocol and avoid posting credential-bearing output.

## Class 71 Linking a remote

*10 min* · [Back to topics](#topics)

**Overview** — Verify the destination before pushing. A remote name such as origin is a local alias for a repository address. Tracking configuration pairs a local branch with an upstream branch.

**Example** — Two folders can both have a remote named origin. Check the owner and repository name locally before publishing a change.

**Practice** — Use `git branch -vv` to identify the current tracking relationship.

## Class 72 Synchronizing changes

*6 min* · [Back to topics](#topics)

**Overview** — Fetch first when you want to inspect incoming work. Fetching updates remote-tracking references. Pulling also integrates changes into the current branch. A fast-forward-only pull stops on divergence.

**Example** — After fetching, `git log --oneline HEAD..origin/main` lists commits on the remote-tracking branch that your current history lacks.

| Operation | Local effect | Remote effect |
| --- | --- | --- |
| Fetch | Update remote-tracking references | Read only |
| Pull | Fetch and integrate into the current branch | Read only |
| Push | Send commits from a selected branch | Update the destination if accepted |

**Practice** — After an authorized fetch, compare `git log --oneline HEAD..origin/main` with the current branch history.

## Class 73 Pushing commits

*4 min* · [Back to topics](#topics)

**Overview** — Publish only the intended branch. A push sends committed changes to the remote. Untracked files and unstaged edits remain local. Review what the outgoing commits include.

**Example** — On a practice feature branch, `git push -u origin HEAD` publishes the current branch and sets its upstream. Confirm the branch name first.

**Practice** — Check `git status -sb` and `git log --oneline origin/main..HEAD` before publishing a practice branch.

## Class 74 Cloning

*4 min* · [Back to topics](#topics)

**Overview** — Use a fresh checkout to test reproducibility. Cloning brings remote history into a local working copy. Ignored secrets and runtime files should be absent. Setup instructions should explain how to create safe examples.

**Example** — If the monitor runs only in the original folder, a fresh clone may reveal a required directory or sample file missing from setup instructions.

**Practice** — Check whether a new reader can run the offline monitoring tests using the README alone.

## Class 75 Pull requests

*2 min* · [Back to topics](#topics)

**Overview** — Explain the reason, test and risk of a change. A pull request compares a proposed branch with a base branch. Review the changed files, validation and any conflict resolution before merging.

**Example** — The [Git lab](Server-Health-Mini-Project.md) settled on 90%. A reviewer should check the exact boundary and confirm which repository receives the change.

**Practice** — Read PR 2 in the monitoring project. Explain how testing 89%, 90% and 91% verifies the boundary.

## Check your understanding

Why do the two repositories warn at different percentages?

<details>
<summary>Show answer</summary>

The 90% rule was merged in the practice repository. The original six-check monitor keeps its 80% threshold. Check the remote, branch and version before comparing results.

</details>

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../DevOps-Lifecycle/Classes.md)
