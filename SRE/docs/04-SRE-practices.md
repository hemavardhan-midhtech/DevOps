# 04 · SRE practices

[Previous](03-SRE-principles.md) · [Course index](README.md) · [Next](05-The-SRE-role.md)

**Learning goal** — Move from detection to recovery, then turn incident evidence into a prevention plan.

## Class 19 Seven everyday practices

*1:58* · **Use incidents to improve how the service is built, tested and operated.**

The course connects monitoring, incident response, postmortems, testing and releases, capacity planning, development and user experience. Monitoring supplies evidence for the other practices. The customer outcome tells the team whether the work helped.

**Example** — A slow checkout may lead to an alert, a rollback, a review, a new load test and a change in scaling rules.

## Class 20 Monitoring in practice

*1:57* · **Page a responder when prompt human action can reduce harm.**

Collect events from applications and infrastructure. Turn them into metrics and dashboards. Track latency, traffic, errors and saturation, which shows how close a resource is to its limit. Reserve urgent alerts for situations that require timely action.

**Example** — Prometheus can collect request counts and Grafana can display the failure rate. Logs and traces can help locate the failing dependency.

## Class 21 Incident response

*4:10* · **Restore service, keep people informed and confirm that users can finish their task.**

Confirm impact, coordinate responders, limit damage and verify recovery. Assign someone to coordinate, someone to investigate and someone to communicate. Rehearse the process so responders know whom to call and where to find recovery steps.

**Example** — If checkouts fail after deployment, pause the rollout. Restore the last healthy version if safe, confirm recovery through successful purchases and update support.

## Class 22 Root cause analysis and postmortems

*5:19* · **Separate the immediate trigger from the conditions that allowed it to spread.**

Reconstruct the timeline and identify contributing conditions. A blameless review asks what information and safeguards people had. Record the affected users, detection delay, recovery actions and follow-up work with owners and dates.

**Example** — A bad configuration triggered the incident. Missing validation let it reach production and a slow alert extended the damage. Address both weaknesses.

## Class 23 Testing and releasing

*6:08* · **Test failure paths and compare a small rollout with a known good version.**

Unit tests check individual functions. Integration tests check interactions. Staging exercises the assembled service. A canary release exposes a small portion of real traffic before wider rollout. High code coverage alone cannot prove the user journey works.

**Example** — Simulate a payment timeout. Verify that retrying produces one order. During a canary, compare completion rates between versions and stop if the new one performs worse.

## Class 24 Capacity planning

*4:50* · **Plan for peak demand and the loss of capacity during recovery.**

Use historical peaks, expected growth and load tests to estimate demand. Scaling out adds instances and scaling in removes them. Scaling up gives an instance more resources and scaling down reduces them. Allow time for new capacity to become ready.

**Example** — If one replica handles 100 requests per second at acceptable latency, 800 requests per second needs eight under ideal conditions. Ten replicas leave two spare if the database can keep up.

## Class 25 Development

*2:45* · **Reserve engineering time for tools that reduce recurring workload.**

SREs write software that makes production easier to operate. The course uses an even split between operational and development work as a planning example. Protect time for improvements so recurring tickets do not consume the whole week.

**Example** — Build a tool that checks service readiness before deployment. Track the manual checks saved and the faulty releases it catches.

## Class 26 User experience

*2:19* · **Check what the customer actually received, even when HTTP reports success.**

Evaluate the whole journey for customers and internal users. A service may return successful responses while producing the wrong result. Internal tools also affect reliability when they make recovery slow or confusing.

**Example** — Measure how often customers receive correct confirmation. For the on-call team, measure how quickly an engineer can identify and roll back the affected version.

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
