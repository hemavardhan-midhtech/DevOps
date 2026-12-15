# 03 · SRE principles

[Previous](02-Measuring-reliability.md) · [Course index](README.md) · [Next](04-SRE-practices.md)

**Learning goal** — Use the seven principles to decide how much risk to accept and which repetitive tasks to remove.

## Class 11 Seven guiding principles

*1:39* · **Connect each principle to a decision someone makes during a release.**

The course groups SRE decisions around risk, objectives, toil, monitoring, automation, release engineering and simplicity. Use them together. An objective defines success, monitoring reveals gaps and engineering work closes them.

**Example** — For a checkout change, choose a target, expose a small share of traffic and watch the result before expanding.

## Class 12 Embracing risk

*2:00* · **Limit the number of users exposed and the time they remain affected.**

Risk combines the chance of failure with its potential impact. A team can reduce exposure by limiting how many users see a change and how long it takes to recover. Some failures, such as duplicate charges, require separate safeguards.

**Example** — Start with a small rollout and prepare a rollback. Verify that repeating a payment request cannot charge the customer twice.

## Class 13 Service level objectives

*2:50* · **Agree on what counts as success before debating the percentage.**

An SLO gives product and engineering teams a common decision rule. Write down the user action, good outcome, eligible population, target and time window. Agree who responds when results deteriorate.

**Example** — Do not rely on average latency alone. A fast majority can hide a small group waiting several seconds. Count the share meeting the threshold.

## Class 14 Eliminating toil

*2:44* · **Measure the repeated work before investing in automation.**

Toil is repetitive operational work that leaves little lasting improvement and usually grows with demand. Track frequency and time spent. First ask whether the task can disappear, then automate what remains.

**Example** — A 15-minute manual check repeated four times each workday costs five hours a week. A reliable automatic check could free that time for engineering.

## Class 15 Monitoring as a principle

*2:41* · **Start with a user symptom, then collect evidence that helps explain it.**

Monitoring gives the team evidence about service behavior over time. It supports diagnosis, capacity planning and release decisions. Start with the user outcome and then identify technical signals that help explain it.

**Example** — Chart checkout success alongside database latency and deployment times. A drop after a release is a clue that needs testing.

## Class 16 Automation

*2:03* · **Give every automated recovery action a success check and a stopping point.**

A machine can perform a repeatable task consistently, even during a traffic spike. An automated mistake can also spread quickly. Define when automation should run, how to verify the outcome and when to stop.

**Example** — Restart a stalled worker once, check whether its queue drains and alert an engineer if recovery fails. Limit retries to avoid a restart loop.

## Class 17 Release engineering

*2:10* · **Deploy the same version you tested and keep a recovery path ready.**

Make the path from code to production reproducible. Build a versioned artifact, test that version, deploy it gradually and verify service health. Record which version ran so the team can reproduce or reverse a change.

**Example** — A pipeline can block a release when integration tests fail. After deployment, compare the new version’s error rate with the previous one.

## Class 18 Simplicity

*2:33* · **Remove steps that make the system harder to understand during an incident.**

Each optional component, configuration switch or dependency adds behavior that someone must understand during an incident. Keep the design understandable and remove complexity that provides little benefit.

**Example** — If three teams maintain nearly identical release scripts, test whether one shared version with clear options can cover their needs.

## Apply the principles to the Bash lab

The [monitor](../../Projects/server-health/health_monitor.sh) replaces repeated checks with one command. Its summary preserves separate warnings and failures. A lock limits overlapping runs. One remaining risk is silence if the scheduler stops. A proposed improvement would check the age of the latest report independently.

## Check your understanding

A worker recovers only after a manual restart. Should it restart every minute?

<details>
<summary>Show answer</summary>

First determine why it stalls. If restarting is safe, try one bounded recovery, check whether queued work finishes and escalate if it fails. Repeated restarts could hide the fault.

</details>

[Previous](02-Measuring-reliability.md) · [Course index](README.md) · [Next](04-SRE-practices.md)
