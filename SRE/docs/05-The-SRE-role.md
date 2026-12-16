# 05 · The SRE role

[Previous](04-SRE-practices.md) · [Course index](README.md) · [Next](06-Adopting-SRE.md)

**Learning goal** — Describe how an SRE combines systems knowledge, programming and communication in daily work.

## Topics

| Class and topic | Time | Overview |
| --- | --- | --- |
| [27 · Defining the role](#class-27-defining-the-role) | 3:40 | Combine software development with ownership of production behavior. |
| [28 · Daily responsibilities](#class-28-daily-responsibilities) | 4:04 | Turn a repeated on-call problem into a specific engineering task. |
| [29 · Who can become an SRE?](#class-29-who-can-become-an-sre) | 4:58 | Build the missing skills between coding, systems work and clear communication. |

## Class 27 Defining the role

*3:40* · [Back to topics](#topics)

**Overview** — Combine software development with ownership of production behavior. A site reliability engineer combines programming and systems knowledge to keep production services dependable as they grow. The role includes understanding failure modes, designing recovery and working with product teams to set achievable targets.

**Example** — For a checkout API, an SRE might define the success metric with developers, build a dashboard and test how the service behaves when a dependency slows down.

**Practice** — Pick one reliability issue and describe the programming task and the operational decision it requires.

## Class 28 Daily responsibilities

*4:04* · [Back to topics](#topics)

**Overview** — Turn a repeated on-call problem into a specific engineering task. Work varies with service health. An on-call engineer handles urgent incidents, coordinates recovery and records follow-up tasks. Between incidents, the team improves deployment tools, investigates performance and removes recurring manual work.

**Example** — After repeated CPU alerts, compare resource use with customer latency. Tune the alert, fix the underlying issue and verify that the next traffic peak passes safely.

| Observation | Engineering task | Evidence of improvement |
| --- | --- | --- |
| Repeated false pages | Tune the alert against historical events | Fewer false pages with real failures still detected |
| Repeated manual restarts | Investigate the stall and add a regression test | Reproduction case passes without manual recovery |

**Practice** — Turn a repeated overnight page into a ticket with an owner, expected outcome and verification date.

## Class 29 Who can become an SRE?

*4:58* · [Back to topics](#topics)

**Overview** — Build the missing skills between coding, systems work and clear communication. Developers can build Linux, networking and troubleshooting skills. System administrators can build programming, testing and version-control skills. Both paths require communication and the ability to explain what users experienced.

**Example** — Practice with a small web service. Read its logs, measure response time, automate a health check and write a short recovery guide another engineer can follow.

**Practice** — Choose a skill gap. Link it to a short lab and describe the evidence you would show in an interview.

## Match a skill to evidence

| Skill | Show it in this repository |
| --- | --- |
| Linux troubleshooting | [Trace a failing web request](../../Linux/Linux-for-SRE.md) |
| Bash automation | [Interpret a failed check](../../Bash/Bash-for-SRE.md) |
| Git investigation | [Find the change behind an alert](../../Git/Git-for-SRE.md) |
| Communication | Summarize impact, action, evidence and what remains uncertain. |

## Check your understanding

How would you explain your monitoring lab in a short interview answer?

<details>
<summary>Show answer</summary>

“Two cron entries could start overlapping runs. I tested the backup separately and verified a locked manual run. All six checks passed. I would next verify the schedule across two intervals.” This distinguishes evidence from a suspected cause.

</details>

[Previous](04-SRE-practices.md) · [Course index](README.md) · [Next](06-Adopting-SRE.md)
