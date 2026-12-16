# 04 · SRE practices

[Previous](03-SRE-principles.md) · [Course index](README.md) · [Next](05-The-SRE-role.md)

**Learning goal** — Move from detection to recovery, then turn incident evidence into a prevention plan.

## Topics

| Class and topic | Time | Overview |
| --- | --- | --- |
| [19 · Seven everyday practices](#class-19-seven-everyday-practices) | 1:58 | Use incidents to improve how the service is built, tested and operated. |
| [20 · Monitoring in practice](#class-20-monitoring-in-practice) | 1:57 | Page a responder when prompt human action can reduce harm. |
| [21 · Incident response](#class-21-incident-response) | 4:10 | Restore service, keep people informed and confirm that users can finish their task. |
| [22 · Root cause analysis and postmortems](#class-22-root-cause-analysis-and-postmortems) | 5:19 | Separate the immediate trigger from the conditions that allowed it to spread. |
| [23 · Testing and releasing](#class-23-testing-and-releasing) | 6:08 | Test failure paths and compare a small rollout with a known good version. |
| [24 · Capacity planning](#class-24-capacity-planning) | 4:50 | Plan for peak demand and the loss of capacity during recovery. |
| [25 · Development](#class-25-development) | 2:45 | Reserve engineering time for tools that reduce recurring workload. |
| [26 · User experience](#class-26-user-experience) | 2:19 | Check what the customer actually received, even when HTTP reports success. |

## Class 19 Seven everyday practices

*1:58* · [Back to topics](#topics)

**Overview** — Use incidents to improve how the service is built, tested and operated. The course connects monitoring, incident response, postmortems, testing and releases, capacity planning, development and user experience. Monitoring supplies evidence for the other practices. The customer outcome tells the team whether the work helped.

**Example** — A slow checkout may lead to an alert, a rollback, a review, a new load test and a change in scaling rules.

**Practice** — Turn a missing-backup incident into one monitoring improvement, one response step and one regression test.

## Class 20 Monitoring in practice

*1:57* · [Back to topics](#topics)

**Overview** — Page a responder when prompt human action can reduce harm. Collect events from applications and infrastructure. Turn them into metrics and dashboards. Track latency, traffic, errors and saturation, which shows how close a resource is to its limit. Reserve urgent alerts for situations that require timely action.

**Example** — Prometheus can collect request counts and Grafana can display the failure rate. Logs and traces can help locate the failing dependency.

**Practice** — Write an alert that names the affected customer action, its impact and the first useful check.

## Class 21 Incident response

*4:10* · [Back to topics](#topics)

**Overview** — Restore service, keep people informed and confirm that users can finish their task. Confirm impact, coordinate responders, limit damage and verify recovery. Assign someone to coordinate, someone to investigate and someone to communicate. Rehearse the process so responders know whom to call and where to find recovery steps.

**Example** — If checkouts fail after deployment, pause the rollout. Restore the last healthy version if safe, confirm recovery through successful purchases and update support.

```mermaid
flowchart TD
    Alert["Confirm user impact"] --> Mitigate["Limit the disruption"]
    Alert --> Update["Communicate impact and next update"]
    Mitigate --> Verify{"Customer task succeeds again?"}
    Verify -->|No| Escalate["Escalate and reassess"]
    Escalate --> Mitigate
    Verify -->|Yes| Recover["Confirm sustained recovery"]
    Update --> Recover
    Recover --> Learn["Document causes and follow-up work"]
```

**Practice** — Draft a three-line incident update with impact, mitigation in progress and the next update time.

## Class 22 Root cause analysis and postmortems

*5:19* · [Back to topics](#topics)

**Overview** — Separate the immediate trigger from the conditions that allowed it to spread. Reconstruct the timeline and identify contributing conditions. A blameless review asks what information and safeguards people had. Record the affected users, detection delay, recovery actions and follow-up work with owners and dates.

**Example** — A bad configuration triggered the incident. Missing validation let it reach production and a slow alert extended the damage. Address both weaknesses.

**Practice** — Separate the observed duplicate reports from possible causes. Name the evidence that would confirm two scheduled runs overlapped.

## Class 23 Testing and releasing

*6:08* · [Back to topics](#topics)

**Overview** — Test failure paths and compare a small rollout with a known good version. Unit tests check individual functions. Integration tests check interactions. Staging exercises the assembled service. A canary release exposes a small portion of real traffic before wider rollout. High code coverage alone cannot prove the user journey works.

**Example** — Simulate a payment timeout. Verify that retrying produces one order. During a canary, compare completion rates between versions and stop if the new one performs worse.

**Practice** — Compare 5 failures in 1,000 baseline requests with 15 in 1,000 canary requests. Decide whether to expand and justify the decision.

## Class 24 Capacity planning

*4:50* · [Back to topics](#topics)

**Overview** — Plan for peak demand and the loss of capacity during recovery. Use historical peaks, expected growth and load tests to estimate demand. Scaling out adds instances and scaling in removes them. Scaling up gives an instance more resources and scaling down reduces them. Allow time for new capacity to become ready.

**Example** — If one replica handles 100 requests per second at acceptable latency, 800 requests per second needs eight under ideal conditions. Ten replicas leave two spare if the database can keep up.

| Workers | Capacity per second | Margin at 320 requests per second |
| --- | --- | --- |
| 4 | 400 | 80 spare |
| 3 | 300 | 20 short |
| 5 | 500 | 180 spare before losing a worker |

**Practice** — Four workers can each handle 100 requests per second. At a peak of 320, determine how much capacity remains after one worker fails.

## Class 25 Development

*2:45* · [Back to topics](#topics)

**Overview** — Reserve engineering time for tools that reduce recurring workload. SREs write software that makes production easier to operate. The course uses an even split between operational and development work as a planning example. Protect time for improvements so recurring tickets do not consume the whole week.

**Example** — Build a tool that checks service readiness before deployment. Track the manual checks saved and the faulty releases it catches.

**Practice** — Sketch a small tool that summarizes recurring warnings. Specify its input, output and behavior when the input is missing.

## Class 26 User experience

*2:19* · [Back to topics](#topics)

**Overview** — Check what the customer actually received, even when HTTP reports success. Evaluate the whole journey for customers and internal users. A service may return successful responses while producing the wrong result. Internal tools also affect reliability when they make recovery slow or confusing.

**Example** — Measure how often customers receive correct confirmation. For the on-call team, measure how quickly an engineer can identify and roll back the affected version.

**Practice** — Write a check that verifies a saved review by ID after reload. Include a duplicate detection step.

## Troubleshooting with four signals

| Signal | Example observation | Next question |
| --- | --- | --- |
| Traffic | Requests doubled | Did demand grow or are clients retrying? |
| Latency | The slowest 5% now wait over two seconds | Which dependency accounts for the delay? |
| Errors | More checkouts time out | Which versions and users are affected? |
| Saturation | Database connection pool is full | Are requests waiting for a connection? |

**Lab comparison.** The [monitoring report](../../Projects/server-health/docs/Automated_Server_Health_Monitoring_System.pdf) records a backup failure and two cron entries. Overlap is a hypothesis. A successful standalone copy establishes that the copy worked during the retest. It cannot establish why the earlier run failed.

## Check your understanding

A new release returns HTTP 200 but users see duplicate orders. What comes first?

<details>
<summary>Show answer</summary>

Stop expanding the release, limit further duplicate writes and coordinate recovery. Verify one order per checkout and reconcile affected orders. Add a retry test before resuming.

</details>

[Previous](03-SRE-principles.md) · [Course index](README.md) · [Next](05-The-SRE-role.md)
