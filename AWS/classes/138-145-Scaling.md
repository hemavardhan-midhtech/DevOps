# Scaling and load balancing

[Previous](133-137-Databases.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](146-152-Applications.md)

**Learning goal** — Show how traffic reaches healthy targets and how capacity changes.

Classes 138–145 · AWS in progress · [Course index](../../Course/README.md)

## Topics

| Class and topic | Time | What you’ll learn |
| --- | --- | --- |
| [138 · Why scale automatically](#class-138-why-scale-automatically) | 7 min | Decide when to increase or reduce capacity. |
| [139 · EC2 Auto Scaling groups](#class-139-ec2-auto-scaling-groups) | 4 min | Interpret the minimum, desired and maximum group sizes. |
| [140 · Scaling policies](#class-140-scaling-policies) | 8 min | Select a scaling signal that reflects work per instance. |
| [141 · Launch templates and older configurations](#class-141-launch-templates-and-older-configurations) | 6 min | Version a launch template and plan a rollout. |
| [142 · Load balancing basics](#class-142-load-balancing-basics) | 3 min | Estimate how much traffic the surviving servers must handle. |
| [143 · Elastic Load Balancing choices](#class-143-elastic-load-balancing-choices) | 5 min | Choose a load balancer by protocol and routing needs. |
| [144 · Listeners, target groups and health](#class-144-listeners-target-groups-and-health) | 5 min | Follow a request from a listener to a healthy target. |
| [145 · Instructor update before deployment](#class-145-instructor-update-before-deployment) | 1 min | Check the instructor’s update before starting class 146. |

## Class 138 Why scale automatically

*7 min* · [Back to topics](#topics)

**Overview** — Scaling out adds instances and scaling in removes them. Scaling up changes the capacity of an individual instance. Automatic scaling uses demand signals or a schedule to adjust capacity.

**Example** — If startup takes five minutes and a sale begins at noon, a scheduled increase at noon leaves early customers waiting. Allow time for launch and health checks.

**Practice** — Sketch the traffic pattern for a book sale. Mark the point when more servers must begin starting to be ready before the peak.

## Class 139 EC2 Auto Scaling groups

*4 min* · [Back to topics](#topics)

**Overview** — An Auto Scaling group maintains desired capacity between minimum and maximum limits. A launch template describes replacement instances. Subnet selection determines which zones can receive them.

**Example** — With three desired instances and two remaining after a failure, the group attempts one replacement. A maximum of six limits how far the group can grow.

**Practice** — With minimum 2, desired 3 and maximum 6, losing one instance calls for a replacement to restore 3, assuming capacity is available.

## Class 140 Scaling policies

*8 min* · [Back to topics](#topics)

**Overview** — Target tracking adjusts capacity toward a chosen metric. Step scaling responds in bands. Scheduled scaling suits known events. Account for application warm-up so the group can respond without oscillating.

**Example** — Requests per target can reveal pressure when each server handles similar requests. For uneven jobs, watch processing time and backlog alongside CPU.

| Policy | Example signal | When it helps |
| --- | --- | --- |
| Target tracking | Average requests per target | Demand changes throughout the day |
| Step scaling | Alarm crosses successive thresholds | A larger spike needs a larger adjustment |
| Scheduled scaling | Known sale start | Capacity needs to arrive before demand |

**Practice** — Compare CPU with requests per target. If traffic rises while the database is saturated, adding web servers alone may increase pressure.

## Class 141 Launch templates and older configurations

*6 min* · [Back to topics](#topics)

**Overview** — A launch template versions the image, instance settings and startup configuration. Prefer templates for new work. Older demonstrations may show launch configurations that new accounts cannot create.

**Example** — If version 4 fixes a startup bug, first test one replacement. Check that existing instances have also moved to the intended version after the rollout.

**Practice** — Identify the template version used by a group. A new version does not automatically replace all existing instances. Plan how to refresh and verify them.

## Class 142 Load balancing basics

*3 min* · [Back to topics](#topics)

**Overview** — A load balancer provides an entry point that distributes work across available servers. Load balancing decides where a request goes. Scaling decides how much serving capacity exists.

**Example** — At 300 requests per second across three equally loaded servers, each sees 100. Losing one raises the average to 150 per survivor until capacity returns.

**Practice** — Draw three servers behind one address. If one disappears, estimate whether the remaining two can handle the same peak load.

## Class 143 Elastic Load Balancing choices

*5 min* · [Back to topics](#topics)

**Overview** — An Application Load Balancer routes HTTP and HTTPS requests using application information such as host or path. A Network Load Balancer handles transport-level traffic. Choose based on the protocol and routing requirement.

**Example** — Use an Application Load Balancer for URL rules such as sending `/api` to a backend. Consider a Network Load Balancer for TCP traffic without URL rules.

**Practice** — A browser site that routes different URL paths to different services fits an ALB. Explain which component handles HTTPS.

## Class 144 Listeners, target groups and health

*5 min* · [Back to topics](#topics)

**Overview** — A listener receives traffic and applies rules. A target group identifies the backends. Health checks use configured paths, ports, match codes and thresholds to assess them.

**Example** — If the health check requests `/health` and the app only serves `/ready`, repeated 404 responses can mark a working process unhealthy.

```mermaid
flowchart TD
    Client["Browser"] --> ALB["HTTPS listener"]
    ALB --> Rule{"Path starts with /api/ ?"}
    Rule -->|Yes| API["API target group"]
    Rule -->|Default| Web["Web target group"]
    API --> A["Healthy API instance"]
    API --> B["Second healthy API instance"]
    Web --> W["Web server"]
    ASG["API Auto Scaling group"] -.->|Maintains capacity| A
    ASG -.->|Maintains capacity| B
```

The solid arrows show possible request paths. The dashed arrows show who maintains the API instances. Check target health separately from instance count.

**Practice** — If a target is unhealthy, compare its health check path with the real route. Inspect response code, port and connectivity before changing capacity.

## Class 145 Instructor update before deployment

*1 min* · [Back to topics](#topics)

**Overview** — This short course notice precedes the two-tier lab. Its specific correction was unavailable in the sidebar. Check the notice in Udemy before using the longer walkthrough.

**Before the lab** — Open the notice in Udemy. Record the affected step, the revised instruction and how you will verify it. The sidebar only provides the notice title.

**Practice** — Record any changed prerequisite, resource link or configuration beside lesson 146. Do not assume the instructor changed a specific service.

## Check your understanding

Does adding a load balancer create more application capacity?

<details>
<summary>Show answer</summary>

It routes traffic. Scaling policies and the Auto Scaling group adjust instance capacity.

</details>

## AWS references

[Launch configurations](https://docs.aws.amazon.com/autoscaling/ec2/userguide/launch-configurations.html) · [Target health](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/target-group-health-checks.html) · [Elastic Load Balancing](https://docs.aws.amazon.com/elasticloadbalancing/latest/userguide/what-is-load-balancing.html)

[Previous](133-137-Databases.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](146-152-Applications.md)
