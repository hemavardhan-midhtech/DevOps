# Which tool do I use?

[Class directory](README.md) · [Projects](../README.md#projects) · [SRE practice](../SRE/docs/README.md#practice-guides)

## Follow one change through the course

Suppose a report contains two results for one run. Use the [monitoring incident](../SRE/docs/Incident-Postmortem.md) to decide what to inspect and how to verify a change.

```mermaid
flowchart TD
    A["Read the report and check cron"] --> B{"Two schedules?"}
    B -->|Yes| C["Review the duplicate and test a lock"]
    B -->|No| D["Check paths, permissions and timestamps"]
    C --> E["Record a reproducible test"]
    D --> E
    E --> F["Review the Git diff and test results"]
    F --> G{"One report per interval?"}
    G -->|Yes| H["Document the evidence"]
    G -->|No| A
```

The locked manual run passed. Verification over two scheduled intervals is still open. The steps below illustrate how the tools fit together.

| Question | Tool | What to look for |
| --- | --- | --- |
| Where am I working? | [WSL and VS Code](../Start-Here/Classes.md) | Compare the project folder with the terminal’s current path. |
| Does the name resolve? | [DNS and curl](../Essentials/Classes.md) | Separate a lookup failure from an HTTP response. |
| Is the service listening? | [Linux and Nginx](../Linux/Classes.md) | Compare the listening port, service state and local response. |
| Can I repeat the check? | [Bash, cron and flock](../Bash/README.md) | Check exit codes, timestamps and how overlapping runs behave. |
| Who changed the threshold? | [Git and GitHub](../Git/README.md) | Compare the file history, pull request and deployed revision. |
| What counts as finished? | [Scrum and Jira](../DevOps-Lifecycle/Jira.md) | Write a testable acceptance criterion and attach evidence. |
| Can this change ship? | [CI/CD](../DevOps-Lifecycle/CI-CD.md) | Check the tested revision, promotion rules and recovery plan. |

## AWS · Connect the components

| Decision | Tools | Practical check |
| --- | --- | --- |
| Who can act and where? | [CLI](../AWS/classes/97-106-Account-and-CLI.md), [IAM and Regions](../AWS/classes/107-112-Regions-and-IAM.md) | Confirm the intended profile and Region privately. |
| Where does a request go? | [VPC and subnets](../AWS/classes/120-124-Networking.md) | Trace routes and allowed connections. |
| What serves the site? | [EC2](../AWS/classes/125-132-Compute.md) and [S3](../AWS/classes/113-119-Storage.md) | Separate runtime behavior from delivery of static assets. |
| Where is state kept? | [EBS](../AWS/classes/113-119-Storage.md) and [RDS](../AWS/classes/133-137-Databases.md) | Decide what needs a volume and what needs relational queries. |
| Can the service survive a failure? | [Load balancing and Auto Scaling](../AWS/classes/138-145-Scaling.md) | Check healthy targets, replacement capacity and the user journey. |
| How can I observe the result? | [CloudWatch reference](../AWS/Cloudwatch.md) | Define a signal for a missing or failed run. |

## Cloud and infrastructure practice

[Azure 156–166](../Azure/README.md) · [Terraform 167–188](../Terraform/README.md) · [Ansible 189–198](../Ansible/README.md)

Compare the network and compute resources for the bookstore in both clouds. Then describe what a Terraform plan should show if you change one resource.

## Coming up

Continue with session 199, Configure passwordless SSH using Terraform. Provision network/VM resources with Terraform, then use Ansible inventory to target and verify authorized hosts.

![Terraform to Ansible workflow](../Ansible/workflow.svg)

| Section | Tool or topic | Question for the next lab |
| --- | --- | --- |
| 10 | Ansible | Can I configure a second host consistently? |
| 11 | Azure DevOps | Which pipeline stage should stop a faulty build? |
| 12 | Docker | How do I package the application with its dependencies? |
| 13 | Kubernetes | Can a replacement workload serve traffic safely? |
| 14 | Capstone | Can another person reproduce the deployment and verify the outcome? |
