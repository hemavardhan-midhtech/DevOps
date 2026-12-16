# Bash for DevOps

[Course index](../Course/README.md) · [Classes 40–50](Classes.md) · [Previous section](../Linux/README.md) · [Next section](../Git/README.md)

[Bash scripting study guide](docs/Bash-Scripting.pdf) · Notes, workflow and practice lab

Start with a question from the Nginx lab. If a web page stops loading, how can I repeat the same checks on the right machine and keep a report?

Open Ubuntu in WSL or a Linux terminal, change to the root of this repository and use Bash for the examples. Lesson 42 is a reading. The rows below cover the ten videos.

| Lesson | Topic | Practice |
| --- | --- | --- |
| 40, 41, 43 | [Bash basics and WSL](Bash-Basics.md) | Identify the machine and interpreter |
| 44 | [First script](First-Script.md) | Separate a syntax error from a failed check |
| 45 | [Variables and arguments](Variables.md) | Change one setting for one run |
| 46, 47 | [Arrays and loops](Arrays-and-Loops.md) | Check paths that contain spaces |
| 48 | [Reports and redirection](Reports.md) | Capture output and errors together |
| 49 | [Conditions and exit codes](Conditions.md) | Test the exact alert boundary |
| 50 | [Functions](Functions.md) | Keep a failure visible after a later success |
| Lab | [Cron and troubleshooting](Cron-and-Troubleshooting.md) | Reproduce a skipped run with a lock |

## Choose an exercise

- **No web server needed.** Run `bash Projects/server-health/test.sh`. The final line should say `All scenarios passed`. The test substitutes predictable readings and uses a temporary folder.
- **Linux web server available.** Read [server_health.sh](server_health.sh), then run `bash Bash/server_health.sh`. Open the report at the printed path. Check which machine generated it before interpreting the results.

## Connect the skills

[Linux for Bash](../Linux/Linux-for-Bash.md) · [Linux for SRE](../Linux/Linux-for-SRE.md) · [Bash for SRE](Bash-for-SRE.md) · [Git for SRE](../Git/Git-for-SRE.md)
