# Scaling and load balancing

[Previous](133-137-Databases.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](146-152-Applications.md)

**Learning goal** — Show how traffic reaches healthy targets and how capacity changes.

Classes 138–145 · AWS in progress · [Course index](../../Course/README.md)

## Class 138 Why scale automatically

*7 min* · **Scaling out adds instances and scaling in removes them.**

Scaling up changes the capacity of an individual instance. Automatic scaling uses demand signals or a schedule to adjust capacity.

**Practice** — Sketch the traffic pattern for a book sale. Mark the point when more servers must begin starting to be ready before the peak.

## Class 139 EC2 Auto Scaling groups

*4 min* · **An Auto Scaling group maintains desired capacity between minimum and maximum limits.**

A launch template describes replacement instances. Subnet selection determines which zones can receive them.

**Practice** — With minimum 2, desired 3 and maximum 6, losing one instance calls for a replacement to restore 3, assuming capacity is available.

## Class 140 Scaling policies

*8 min* · **Target tracking adjusts capacity toward a chosen metric.**

Step scaling responds in bands. Scheduled scaling suits known events. Account for application warm-up so the group can respond without oscillating.

**Practice** — Compare CPU with requests per target. If traffic rises while the database is saturated, adding web servers alone may increase pressure.

## Class 141 Launch templates and older configurations

*6 min* · **A launch template versions the image, instance settings and startup configuration.**

Prefer templates for new work. Older demonstrations may show launch configurations that new accounts cannot create.

**Practice** — Identify the template version used by a group. A new version does not automatically replace all existing instances. Plan how to refresh and verify them.

## Class 142 Load balancing basics

*3 min* · **A load balancer provides an entry point that distributes work across available servers.**

Load balancing decides where a request goes. Scaling decides how much serving capacity exists.

**Practice** — Draw three servers behind one address. If one disappears, estimate whether the remaining two can handle the same peak load.

## Class 143 Elastic Load Balancing choices

*5 min* · **An Application Load Balancer routes HTTP and HTTPS requests using application information such as host or path.**

A Network Load Balancer handles transport-level traffic. Choose based on the protocol and routing requirement.

**Practice** — A browser site that routes different URL paths to different services fits an ALB. Explain which component handles HTTPS.

## Class 144 Listeners, target groups and health

*5 min* · **A listener receives traffic and applies rules.**

A target group identifies the backends. Health checks use configured paths, ports, match codes and thresholds to assess them.

**Practice** — If a target is unhealthy, compare its health check path with the real route. Inspect response code, port and connectivity before changing capacity.

## Class 145 Instructor update before deployment

*1 min* · **This short course notice precedes the two-tier lab.**

Its specific correction was unavailable in the sidebar. Check the notice in Udemy before using the longer walkthrough.

**Practice** — Record any changed prerequisite, resource link or configuration beside lesson 146. Do not assume the instructor changed a specific service.

## Check your understanding

Does adding a load balancer create more application capacity?

<details>
<summary>Show answer</summary>

It routes traffic. Scaling policies and the Auto Scaling group adjust instance capacity.

</details>

## AWS references

[Launch configurations](https://docs.aws.amazon.com/autoscaling/ec2/userguide/launch-configurations.html) · [Target health](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/target-group-health-checks.html) · [Elastic Load Balancing](https://docs.aws.amazon.com/elasticloadbalancing/latest/userguide/what-is-load-balancing.html)

[Previous](133-137-Databases.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](146-152-Applications.md)
