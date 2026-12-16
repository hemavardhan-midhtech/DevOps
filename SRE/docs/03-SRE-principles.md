# 03 · SRE principles

[Previous](02-Measuring-reliability.md) · [Course index](README.md) · [Next](04-SRE-practices.md)

**Learning goal** — Use the seven principles to decide how much risk to accept and which repetitive tasks to remove.

## Topics

| Class and topic | Time | Overview |
| --- | --- | --- |
| [11 · Seven guiding principles](#class-11-seven-guiding-principles) | 1:39 | Connect each principle to a decision someone makes during a release. |
| [12 · Embracing risk](#class-12-embracing-risk) | 2:00 | Limit the number of users exposed and the time they remain affected. |
| [13 · Service level objectives](#class-13-service-level-objectives) | 2:50 | Agree on what counts as success before debating the percentage. |
| [14 · Eliminating toil](#class-14-eliminating-toil) | 2:44 | Measure the repeated work before investing in automation. |
| [15 · Monitoring as a principle](#class-15-monitoring-as-a-principle) | 2:41 | Start with a user symptom, then collect evidence that helps explain it. |
| [16 · Automation](#class-16-automation) | 2:03 | Give every automated recovery action a success check and a stopping point. |
| [17 · Release engineering](#class-17-release-engineering) | 2:10 | Deploy the same version you tested and keep a recovery path ready. |
| [18 · Simplicity](#class-18-simplicity) | 2:33 | Remove steps that make the system harder to understand during an incident. |

## Class 11 Seven guiding principles

*1:39* · [Back to topics](#topics)

**Overview** — Connect each principle to a decision someone makes during a release. The course groups SRE decisions around risk, objectives, toil, monitoring, automation, release engineering and simplicity. Use them together. An objective defines success, monitoring reveals gaps and engineering work closes them.

**Example** — For a checkout change, choose a target, expose a small share of traffic and watch the result before expanding.

**Practice** — Choose one release decision and connect it to two principles. Explain what evidence each principle calls for.

## Class 12 Embracing risk

*2:00* · [Back to topics](#topics)

**Overview** — Limit the number of users exposed and the time they remain affected. Risk combines the chance of failure with its potential impact. A team can reduce exposure by limiting how many users see a change and how long it takes to recover. Some failures, such as duplicate charges, require separate safeguards.

**Example** — Start with a small rollout and prepare a rollback. Verify that repeating a payment request cannot charge the customer twice.

**Practice** — Compare exposing 5% and 50% of 20,000 users to a new version. Set a stop condition before expanding.

## Class 13 Service level objectives

*2:50* · [Back to topics](#topics)

**Overview** — Agree on what counts as success before debating the percentage. An SLO gives product and engineering teams a common decision rule. Write down the user action, good outcome, eligible population, target and time window. Agree who responds when results deteriorate.

**Example** — Do not rely on average latency alone. A fast majority can hide a small group waiting several seconds. Count the share meeting the threshold.

**Practice** — Decide whether a correct checkout that takes seven seconds meets a two-second objective. Write the exact counting rule.

## Class 14 Eliminating toil

*2:44* · [Back to topics](#topics)

**Overview** — Measure the repeated work before investing in automation. Toil is repetitive operational work that leaves little lasting improvement and usually grows with demand. Track frequency and time spent. First ask whether the task can disappear, then automate what remains.

**Example** — A 15-minute manual check repeated four times each workday costs five hours a week. A reliable automatic check could free that time for engineering.

| Repeated work | Calculation | Result |
| --- | --- | --- |
| Weekly effort | 8 minutes × 5 checks | 40 minutes |
| One-time automation work | 4 hours × 60 | 240 minutes |
| Break-even point | 240 ÷ 40 | 6 weeks before maintenance costs |

**Practice** — A check takes eight minutes and runs five times a week. Calculate how many weeks of saved effort would repay four hours of engineering time.

## Class 15 Monitoring as a principle

*2:41* · [Back to topics](#topics)

**Overview** — Start with a user symptom, then collect evidence that helps explain it. Monitoring gives the team evidence about service behavior over time. It supports diagnosis, capacity planning and release decisions. Start with the user outcome and then identify technical signals that help explain it.

**Example** — Chart checkout success alongside database latency and deployment times. A drop after a release is a clue that needs testing.

**Practice** — Pair a rise in failed review submissions with one application metric and one database metric that could explain it.

## Class 16 Automation

*2:03* · [Back to topics](#topics)

**Overview** — Give every automated recovery action a success check and a stopping point. A machine can perform a repeatable task consistently, even during a traffic spike. An automated mistake can also spread quickly. Define when automation should run, how to verify the outcome and when to stop.

**Example** — Restart a stalled worker once, check whether its queue drains and alert an engineer if recovery fails. Limit retries to avoid a restart loop.

**Practice** — Design a retry rule with a maximum attempt count, a success signal and a clear point for human escalation.

## Class 17 Release engineering

*2:10* · [Back to topics](#topics)

**Overview** — Deploy the same version you tested and keep a recovery path ready. Make the path from code to production reproducible. Build a versioned artifact, test that version, deploy it gradually and verify service health. Record which version ran so the team can reproduce or reverse a change.

**Example** — A pipeline can block a release when integration tests fail. After deployment, compare the new version’s error rate with the previous one.

**Practice** — Record a build identifier, its test result and the previous working version. Explain how to verify a rollback.

## Class 18 Simplicity

*2:33* · [Back to topics](#topics)

**Overview** — Remove steps that make the system harder to understand during an incident. Each optional component, configuration switch or dependency adds behavior that someone must understand during an incident. Keep the design understandable and remove complexity that provides little benefit.

**Example** — If three teams maintain nearly identical release scripts, test whether one shared version with clear options can cover their needs.

**Practice** — Find two places that set the same threshold. Propose one source of truth and a test that detects disagreement.

## Apply the principles to the Bash lab

The [monitor](../../Projects/server-health/health_monitor.sh) replaces repeated checks with one command. Its summary preserves separate warnings and failures. A lock limits overlapping runs. One remaining risk is silence if the scheduler stops. A proposed improvement would check the age of the latest report independently.

## Check your understanding

A worker recovers only after a manual restart. Should it restart every minute?

<details>
<summary>Show answer</summary>

First determine why it stalls. If restarting is safe, try one bounded recovery, check whether queued work finishes and escalate if it fails. Repeated restarts could hide the fault.

</details>

[Previous](02-Measuring-reliability.md) · [Course index](README.md) · [Next](04-SRE-practices.md)
