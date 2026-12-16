# 04 · Bash

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../Git/Classes.md)

**Learning goal** — Turn individual Linux checks into a report that preserves warnings and failures.

Classes 40–50 · Lessons completed · Durations rounded by Udemy

## Topics

| Class and topic | Time | Overview |
| --- | --- | --- |
| [40 · Shell and Bash](#class-40-shell-and-bash) | 6 min | Choose the interpreter the script expects. |
| [41 · Bash environment](#class-41-bash-environment) | 4 min | Measure the intended host. |
| [42 · Before installing WSL](#class-42-before-installing-wsl) | 1 min | Check the instructor’s prerequisite note. |
| [43 · Ubuntu under WSL](#class-43-ubuntu-under-wsl) | 8 min | Confirm the Linux environment is usable. |
| [44 · First Bash script](#class-44-first-bash-script) | 9 min | Check syntax before execution. |
| [45 · Variables and arguments](#class-45-variables-and-arguments) | 7 min | Keep configuration separate from check logic. |
| [46 · Arrays](#class-46-arrays) | 4 min | Store related paths in one collection. |
| [47 · Loops](#class-47-loops) | 6 min | Apply the same check to every item. |
| [48 · Writing reports](#class-48-writing-reports) | 7 min | Keep errors with the report they explain. |
| [49 · Conditionals](#class-49-conditionals) | 8 min | Test exactly at the warning threshold. |
| [50 · Functions](#class-50-functions) | 6 min | Keep a failure visible after later checks succeed. |

## Class 40 Shell and Bash

*6 min* · [Back to topics](#topics)

**Overview** — Choose the interpreter the script expects. The terminal accepts input, the shell interprets commands and a script stores them for reuse. Bash adds features such as arrays that other shells may reject.

**Example** — A script that declares an array needs Bash syntax support. Running it with `sh` on Ubuntu can fail even when the file begins with a Bash shebang.

**Practice** — Compare `bash --version` with the first line of the health script.

## Class 41 Bash environment

*4 min* · [Back to topics](#topics)

**Overview** — Measure the intended host. A script running locally inspects the local disk and memory even if its URL points to another server. Choose a local or remote shell deliberately.

**Example** — A report created in WSL describes that Linux environment. Label the host before comparing its memory usage with Windows Task Manager.

**Practice** — Run `hostname` and decide which machine will supply each reading.

## Class 42 Before installing WSL

*1 min* · [Back to topics](#topics)

**Overview** — Check the instructor’s prerequisite note. This reading precedes Windows setup. The sidebar does not show the full instructions. Existing WSL users can first inspect their installed distributions.

**Example** — Use the course note to check the required Windows features and any restart instructions. Keep a record of what already works before changing setup.

**Practice** — Read the note in Udemy. In PowerShell, inspect `wsl --list --verbose` before changing anything.

## Class 43 Ubuntu under WSL

*8 min* · [Back to topics](#topics)

**Overview** — Confirm the Linux environment is usable. Ubuntu has its own Linux user and tools. Service management depends on the environment’s init process. A working terminal alone does not verify cron.

**Example** — Run `pwd` inside Ubuntu. A path under `/mnt/c` usually points to Windows storage, while a path under `/home` is normally in the Linux filesystem.

**Practice** — Open Ubuntu and run `whoami`, `bash --version` and `ps -p 1 -o comm=`.

## Class 44 First Bash script

*9 min* · [Back to topics](#topics)

**Overview** — Check syntax before execution. A shebang selects the interpreter for direct execution. Running a file through Bash reads the script explicitly. Syntax validation cannot prove the monitored service is healthy.

**Example** — A missing `fi` can fail a syntax check. A misspelled filename can pass syntax validation and still fail when the script runs.

**Practice** — From the repository root run `bash -n Bash/server_health.sh`. A successful parse normally prints nothing.

## Class 45 Variables and arguments

*7 min* · [Back to topics](#topics)

**Overview** — Keep configuration separate from check logic. Variables give names to thresholds, URLs and service names. Quoting keeps expanded values together. A command-specific environment variable changes one invocation.

**Example** — In `DISK_THRESHOLD=90 bash Bash/server_health.sh`, only this invocation receives the override. The saved default stays at 80.

**Practice** — Run `DISK_THRESHOLD=101 bash Bash/server_health.sh`. The validation check should reject it with exit code 2.

## Class 46 Arrays

*4 min* · [Back to topics](#topics)

**Overview** — Store related paths in one collection. An indexed array keeps each directory as a separate entry. Quoting the full array expansion preserves paths containing spaces.

**Example** — A directory named `example folder` is one array item. Quoting the expansion preserves the space when that item is passed to a command.

**Practice** — Create `paths=("/var/log" "/tmp/example folder")` in Bash. Inspect the first entry with `echo "${paths[0]}"`.

## Class 47 Loops

*6 min* · [Back to topics](#topics)

**Overview** — Apply the same check to every item. A for loop avoids separate copies of a check. Record missing paths explicitly so an incomplete result is visible.

**Example** — With two paths and one missing directory, the loop should report both results. Stopping at the first missing path hides later evidence.

**Practice** — With the previous array, run `for path in "${paths[@]}"; do echo "$path"; done`. Expect two lines.

## Class 48 Writing reports

*7 min* · [Back to topics](#topics)

**Overview** — Keep errors with the report they explain. Redirecting output to a fresh file preserves previous results. Redirecting standard error afterward captures diagnostic messages in the same destination.

**Example** — In `command > report.log 2>&1`, the shell redirects standard output first and then sends errors to the same file. Using an existing filename replaces its contents.

| Operator | Effect |
| --- | --- |
| `>` | Create or replace an output file |
| `>>` | Append output |
| `2>` | Redirect standard error |
| `2>&1` | Send errors to the current destination of standard output |

**Practice** — Find `2>&1` in the short script. Explain why the output file is selected first.

## Class 49 Conditionals

*8 min* · [Back to topics](#topics)

**Overview** — Test exactly at the warning threshold. An inclusive comparison warns at the limit. A strict comparison waits until the reading exceeds it. Validate a number before comparing it.

**Example** — At 80% the [short monitor](server_health.sh) uses a strict comparison. The [project disk check](../Projects/server-health/scripts/disk_check.sh) includes the threshold itself.

| Disk usage | Short script, greater than 80 | Project check, at least 80 |
| --- | --- | --- |
| 79% | Healthy | Healthy |
| 80% | Healthy | Warning |
| 81% | Warning | Warning |

**Practice** — Predict the results for 79%, 80% and 81%. Compare the short script with the six-check project.

## Class 50 Functions

*6 min* · [Back to topics](#topics)

**Overview** — Keep a failure visible after later checks succeed. A function can return status to its caller. The caller can count failures and continue collecting evidence from other checks.

**Example** — A disk warning followed by a successful HTTP check should still produce a warning. If configuration backup also fails, the project returns failure.

```mermaid
flowchart TD
    Checks["Collect all six results"] --> Failed{"Any failures?"}
    Failed -->|Yes| F["Exit 2 · Failure"]
    Failed -->|No| Warn{"Any warnings?"}
    Warn -->|Yes| W["Exit 1 · Warning"]
    Warn -->|No| H["Exit 0 · Healthy"]
```

**Practice** — Run `bash Projects/server-health/test.sh`. Find the scenario in which a warning and a failure occur together.

## Check your understanding

If HTTP succeeds after a disk warning, what should the final status be?

<details>
<summary>Show answer</summary>

The six-check monitor should still warn unless another check failed. Keep counters across all checks instead of returning only the last status.

</details>

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../Git/Classes.md)
