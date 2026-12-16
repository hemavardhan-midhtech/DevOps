# 04 · Bash

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../Git/Classes.md)

**Learning goal** — Turn individual Linux checks into a report that preserves warnings and failures.

Classes 40–50 · Lessons completed · Durations rounded by Udemy

## Class 40 Shell and Bash

*6 min* · **Choose the interpreter the script expects.**

The terminal accepts input, the shell interprets commands and a script stores them for reuse. Bash adds features such as arrays that other shells may reject.

**Practice** — Compare `bash --version` with the first line of the health script.

## Class 41 Bash environment

*4 min* · **Measure the intended host.**

A script running locally inspects the local disk and memory even if its URL points to another server. Choose a local or remote shell deliberately.

**Practice** — Run `hostname` and decide which machine will supply each reading.

## Class 42 Before installing WSL

*1 min* · **Check the instructor’s prerequisite note.**

This reading precedes Windows setup. The sidebar does not show the full instructions. Existing WSL users can first inspect their installed distributions.

**Practice** — Read the note in Udemy. In PowerShell, inspect `wsl --list --verbose` before changing anything.

## Class 43 Ubuntu under WSL

*8 min* · **Confirm the Linux environment is usable.**

Ubuntu has its own Linux user and tools. Service management depends on the environment’s init process. A working terminal alone does not verify cron.

**Practice** — Open Ubuntu and run `whoami`, `bash --version` and `ps -p 1 -o comm=`.

## Class 44 First Bash script

*9 min* · **Check syntax before execution.**

A shebang selects the interpreter for direct execution. Running a file through Bash reads the script explicitly. Syntax validation cannot prove the monitored service is healthy.

**Practice** — From the repository root run `bash -n Bash/server_health.sh`. A successful parse normally prints nothing.

## Class 45 Variables and arguments

*7 min* · **Keep configuration separate from check logic.**

Variables give names to thresholds, URLs and service names. Quoting keeps expanded values together. A command-specific environment variable changes one invocation.

**Practice** — Run `DISK_THRESHOLD=101 bash Bash/server_health.sh`. The validation check should reject it with exit code 2.

## Class 46 Arrays

*4 min* · **Store related paths in one collection.**

An indexed array keeps each directory as a separate entry. Quoting the full array expansion preserves paths containing spaces.

**Practice** — Create `paths=("/var/log" "/tmp/example folder")` in Bash. Inspect the first entry with `echo "${paths[0]}"`.

## Class 47 Loops

*6 min* · **Apply the same check to every item.**

A for loop avoids separate copies of a check. Record missing paths explicitly so an incomplete result is visible.

**Practice** — With the previous array, run `for path in "${paths[@]}"; do echo "$path"; done`. Expect two lines.

## Class 48 Writing reports

*7 min* · **Keep errors with the report they explain.**

Redirecting output to a fresh file preserves previous results. Redirecting standard error afterward captures diagnostic messages in the same destination.

**Practice** — Find `2>&1` in the short script. Explain why the output file is selected first.

## Class 49 Conditionals

*8 min* · **Test exactly at the warning threshold.**

An inclusive comparison warns at the limit. A strict comparison waits until the reading exceeds it. Validate a number before comparing it.

**Practice** — Predict the results for 79%, 80% and 81%. Compare the short script with the six-check project.

## Class 50 Functions

*6 min* · **Keep a failure visible after later checks succeed.**

A function can return status to its caller. The caller can count failures and continue collecting evidence from other checks.

**Practice** — Run `bash Projects/server-health/test.sh`. Find the scenario in which a warning and a failure occur together.

## Check your understanding

If HTTP succeeds after a disk warning, what should the final status be?

<details>
<summary>Show answer</summary>

The six-check monitor should still warn unless another check failed. Keep counters across all checks instead of returning only the last status.

</details>

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../Git/Classes.md)
