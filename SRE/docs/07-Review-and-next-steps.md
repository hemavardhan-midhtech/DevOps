# 07 · Review and next steps

[Previous](06-Adopting-SRE.md) · [Course index](README.md)

**Learning goal** — Explain the course in one scenario and identify different next steps for managers and engineers.

## Topics

| Class and topic | Time | Overview |
| --- | --- | --- |
| [34 · Course recap](#class-34-course-recap) | 1:22 | Explain the chain from customer expectations to a release decision. |
| [35 · Managers and senior leaders](#class-35-managers-and-senior-leaders) | 1:21 | Give a pilot team time, authority and a measurable goal. |
| [36 · Software engineers and system administrators](#class-36-software-engineers-and-system-administrators) | 1:05 | Use the course slides for review and demonstrate one concept with a small lab. |

## Class 34 Course recap

*1:22* · [Back to topics](#topics)

**Overview** — Explain the chain from customer expectations to a release decision. Start with a customer action. Choose an indicator, set an objective and quantify the permitted failures. Monitor actual outcomes, respond to incidents and use what you learn to improve the service. Check the result against the original objective.

**Example** — Explain the sequence aloud. The SLI tells us what happened. The SLO tells us what we aim for. The SLA records the commitment. The error budget tells us how much failure the objective permits.

**Practice** — Explain an exhausted error budget in three sentences covering customer impact, the release decision and the next measurement.

## Class 35 Managers and senior leaders

*1:21* · [Back to topics](#topics)

**Overview** — Give a pilot team time, authority and a measurable goal. Assess current skills, recurring work and service health before expanding the team. Choose a small pilot and give its members time to make improvements. Review results with product owners and adapt the staffing model as needs change.

**Example** — Ask which incident keeps returning and what work would prevent it. Assign an owner, fund the work and schedule a review of the outcome.

| Pilot question | Example answer |
| --- | --- |
| Which customer action? | Submit a review |
| What counts as success? | Exactly one review saved within two seconds |
| Who can act? | Review service team |
| When to reassess? | After a 28-day measurement window |

**Practice** — Write a pilot proposal with a measurable goal, protected engineering time and a date for reviewing the result.

## Class 36 Software engineers and system administrators

*1:05* · [Back to topics](#topics)

**Overview** — Use the course slides for review and demonstrate one concept with a small lab. The closing class points learners to the course slides. For independent practice, choose one service and work through monitoring, automation and recovery. Write down what you learned in terms another engineer can use.

**Example** — Run a small local app, measure successful requests, simulate a failure in the test environment and verify recovery. Write a short postmortem with one preventive action.

**Practice** — Use the offline exercise below. Explain why passing the simulated checks cannot establish a monthly reliability percentage.

## Independent practice with the existing project

From the repository root on Linux, run `bash Projects/server-health/test.sh`. The [test harness](../../Projects/server-health/test.sh) simulates system readings. Predict the result before reading the output.

| Scenario | Healthy | Warnings | Failures |
| --- | ---: | ---: | ---: |
| Normal sample | 6 | 0 | 0 |
| Error in sample log | 5 | 1 | 0 |
| Same error and missing configuration | 4 | 1 | 1 |

**What this proves.** The script classifies these sample outcomes correctly if the suite passes. Measuring real availability would require eligible events over a defined time window. Six passing checks from one run cannot establish a monthly SLO.

## Check your understanding

A team uses up its error budget during a rollout. What should each role do?

<details>
<summary>Show answer</summary>

Engineers limit harm, verify recovery and test a fix. Managers help prioritize the reliability work and protect time for it. Reassess the release against the agreed policy before expanding.

</details>

[Previous](06-Adopting-SRE.md) · [Course index](README.md)
