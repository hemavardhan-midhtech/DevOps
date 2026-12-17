# AWS Cloud · Section 7

[Course index](../Course/README.md) · [Tools and workflows](../Course/Tools.md) · [Previous section](../DevOps-Lifecycle/README.md)

**In progress since December 16, 2026** · 64 numbered classes · 11 h 8 min on Udemy

**AWS progress** · Completed through [121 · Virtual Private Cloud](classes/120-124-Networking.md#class-121-virtual-private-cloud) · 33 of 64 classes · [Next · 122 · Routes, internet gateways and NAT](classes/120-124-Networking.md#class-122-routes-internet-gateways-and-nat)

[Open the course](https://www.udemy.com/course/devops-for-beginners-docker-k8s-cloud-cicd-4-projects/) · [Seven assignments](Assignments.md) · [Learning journal](../README.md)

**[Browse all 64 class overviews](classes/README.md)** · [View AWS architecture diagrams](architecture-diagrams/Diagrams.md)

Start at [89 · Introduction](classes/89-96-Foundations.md). Each class has an overview, an example or study prompt, and a practical check. The nine groups below are study aids within one Udemy section. Use your lesson number to find the matching guide.

| Classes | Study guide | What to learn |
| --- | --- | --- |
| 89–96 | [Cloud fundamentals](classes/89-96-Foundations.md) | Explain what changes when a workload moves from a data center to cloud services. |
| 97–106 | [Account, billing and CLI](classes/97-106-Account-and-CLI.md) | Identify the active account and profile before you provision anything. |
| 107–112 | [Regions and IAM](classes/107-112-Regions-and-IAM.md) | Separate resource location from permission to access it. |
| 113–119 | [S3, websites and EBS](classes/113-119-Storage.md) | Choose object or block storage and explain where each file lives. |
| 120–124 | [VPC networking](classes/120-124-Networking.md) | Trace a request across subnets and access controls. |
| 125–132 | [EC2 and React](classes/125-132-Compute.md) | Explain why a running VM can still serve a broken website. |
| 133–137 | [RDS and EpicBooks](classes/133-137-Databases.md) | Distinguish application, connection and data problems. |
| 138–145 | [Scaling and load balancing](classes/138-145-Scaling.md) | Show how traffic reaches healthy targets and how capacity changes. |
| 146–152 | [Two-tier and three-tier applications](classes/146-152-Applications.md) | Trace a review from the browser to durable storage and identify failure points. |

## How the applications fit together

The diagram is one example for the Book Review lab. The public entry point forwards requests to the application. The browser never needs database credentials.

```mermaid
flowchart TD
    B[Browser] -->|Load page| F[Frontend hosting]
    B -->|Submit review over HTTPS| LB[Application Load Balancer]
    LB --> A[App in zone A]
    LB --> C[App in zone B]
    A --> D[(Private RDS database)]
    C --> D
    D -. Standby replication .-> S[(Multi-AZ standby)]
```

**SRE check** — A homepage response alone cannot establish that a review was saved. Measure successful submissions, latency and duplicate writes. Compare with the [six-check Linux monitor](../Projects/server-health/README.md).

## Study notes and limits

- The December 16 player shows **Start Here** before Essentials. AWS is now Section 7. Earlier PDFs and daily entries retain their [original numbers](../Course/README.md#matching-older-notes-to-the-player).
- The class sequence and rounded durations come from the signed-in Udemy outline. These are original topic summaries and practice prompts. They do not reproduce the videos or establish completion.
- **Before lesson 146**, open the instructor’s update in 145. Its exact instructions were unavailable in the outline. The focus areas for 148–150 are suggested study topics.
- Quizzes are omitted. The assignments are practice briefs, separate from the numbered lessons.

## Existing reference notes

[IAM](IAM.md) · [EC2](EC2.md) · [VPC](VPC.md) · [S3](S3.md) · [RDS](RDS.md) · [CloudWatch](Cloudwatch.md)
