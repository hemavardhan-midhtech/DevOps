# DevOps & Site Reliability Engineering

I’m learning how to run a Linux service, automate health checks with Bash, and use Git to review and test changes.

[Projects](#projects) · [Course progress](#course-progress) · [SRE notes](#sre-notes) · [Reference library](#reference-library) · [Daily log](DAILY.md)

> **Current focus · DevOps Lifecycle**<br>
> Completed SDLC, Agile and Scrum through lesson 73. Next up is Jira setup and sprint planning.

## Projects

### [Automated server health monitoring](Projects/server-health/README.md)

A Bash monitor checks disk space, memory, a process, an HTTP endpoint and application logs, then backs up a configuration file. After finding conflicting reports and duplicate cron entries, I tested a lock to prevent overlapping runs.

**Lab result** · All six checks passed in a locked manual run on Ubuntu under WSL. Verification of the recurring schedule is still open.

[Monitor script](Projects/server-health/health_monitor.sh) · [Project report (PDF)](Projects/server-health/docs/Automated_Server_Health_Monitoring_System.pdf) · [Word report](Projects/server-health/docs/Automated_Server_Health_Monitoring_System.docx) · [Incident review](SRE/docs/Incident-Postmortem.md)

<details>
<summary><strong>Run the offline demo on Linux or WSL</strong></summary>

From the repository root, run the [test script](Projects/server-health/test.sh). It uses simulated readings in a temporary directory.

```bash
bash Projects/server-health/test.sh
```

| Scenario | Healthy | Warnings | Failures |
| --- | ---: | ---: | ---: |
| All checks pass | 6 | 0 | 0 |
| Error in sample log | 5 | 1 | 0 |
| Log error and missing configuration | 4 | 1 | 1 |

A successful test run ends with `All scenarios passed`. For a shorter example, see the [standalone Bash health report](Bash/server_health.sh).

</details>

### [Git workflow and merge conflict resolution](Git/Server-Health-Mini-Project.md)

Two branches changed the same disk warning threshold. [PR #1](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/1) set it to 85%. [PR #2](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/2) resolved the conflict at 90%. Both changes merged in the [Git practice repository](https://github.com/hemavardhan-midhtech/sre-monitoring-git). The original monitor here still warns at 80%.

<a name="completed-topics"></a>

## Course progress

[DevOps for Beginners on Udemy](https://www.udemy.com/course/devops-for-beginners-docker-k8s-cloud-cicd-4-projects/) · [12-week study plan (PDF)](Resources/DevOps-Study-Guide.pdf) · [Daily log](DAILY.md)

| Section | Topic | Progress | Study material |
| --- | --- | --- | --- |
| 01 | [Networking and tools](Sessions.md#essentials) | Completed | [Guide (PDF)](Essentials/docs/Networking-and-Tools.pdf) |
| 02 | [Linux](Sessions.md#linux) | Completed | [Guide (PDF)](Linux/docs/Linux-for-DevOps.pdf) |
| 03 | [Bash](Bash/README.md) | Completed | [Guide (PDF)](Bash/docs/Bash-Scripting.pdf) |
| 04 | [Git and GitHub](Git/Course.md#git-and-github) | Lessons completed | [Commands (HTML)](Git/Git_Commands_Color_Enhanced.html) |
| 05 | [DevOps Lifecycle](DevOps-Lifecycle/README.md) | **In progress** | [SDLC](DevOps-Lifecycle/SDLC.md) · [Agile](DevOps-Lifecycle/Agile.md) · [Scrum](DevOps-Lifecycle/Scrum.md) |

[Lessons 1–41](Sessions.md) · [Lessons 42–79](Git/Course.md)

<details>
<summary>View the Scrum example for the monitoring project</summary>

![Example Sprint for preventing overlapping monitoring runs](DevOps-Lifecycle/images/Scrum.svg)

</details>

<details>
<summary>Upcoming sections 6–13 and planned projects</summary>

| Section | Topic | Status |
| --- | --- | --- |
| 6 | AWS Cloud | Not started |
| 7 | Azure Cloud | Not started |
| 8 | Terraform and infrastructure as code | Not started |
| 9 | Ansible configuration management | Not started |
| 10 | CI/CD with Azure DevOps | Not started |
| 11 | Docker | Not started |
| 12 | Kubernetes | Not started |
| 13 | Capstone project | Not started |

Planned course projects include Book Review App, The Epic Book, My React App and Personal Portfolio Template.

</details>

## SRE notes

**[SRE – The Big Picture](SRE/docs/README.md)** is a separate course covering 36 classes across seven sections. The notes explain how to measure reliability, respond to incidents and decide when to slow a release.

[Revision PDF](SRE/docs/SRE-The-Big-Picture-Notes.pdf) · [Six practice guides](SRE/docs/README.md#practice-guides) · [Error budget calculations](SRE/docs/SLI-SLO-SLA-Calculations.md) · [Interview questions](SRE/docs/SRE-Interview-Questions.md)

## Reference library

| Practical question | Guide |
| --- | --- |
| How do I turn a disk reading into a script? | [Linux for Bash](Linux/Linux-for-Bash.md) |
| Why is a website unavailable if its process is running? | [Linux for SRE](Linux/Linux-for-SRE.md) |
| Which health check needs attention? | [Bash for SRE](Bash/Bash-for-SRE.md) |
| Which commit changed an alert rule? | [Git for SRE](Git/Git-for-SRE.md) |

<details>
<summary>Browse individual Linux, Bash, Git and AWS notes</summary>

**Linux**<br>
[Basics](Linux/Linux-Basics.md) · [Filesystem](Linux/File-System.md) · [Commands](Linux/Linux-Commands.md) · [Users](Linux/User-Management.md) · [Networking](Linux/Networking.md) · [Troubleshooting](Linux/Troubleshooting.md)

**Bash**<br>
[Topic index](Bash/README.md) · [Variables](Bash/Variables.md) · [Loops](Bash/Arrays-and-Loops.md) · [Reports](Bash/Reports.md) · [Conditions](Bash/Conditions.md) · [Functions](Bash/Functions.md) · [Cron](Bash/Cron-and-Troubleshooting.md)

**Git**<br>
[Basics](Git/Git-Basics.md) · [Commands](Git/Git-Commands.md) · [Interactive guide (HTML)](Git/Git_Commands_Color_Enhanced.html) · [Branches](Git/Branching.md) · [Merge strategies](Git/Merge-Strategies.md) · [GitHub workflows](Git/GitHub-Workflows.md)

**AWS**<br>
[IAM](AWS/IAM.md) · [EC2](AWS/EC2.md) · [VPC](AWS/VPC.md) · [S3](AWS/S3.md) · [RDS](AWS/RDS.md) · [CloudWatch](AWS/Cloudwatch.md) · [Architecture](AWS/architecture-diagrams/Diagrams.md)

The AWS notes are from earlier study. The current course review has not reached AWS yet.

</details>

<details>
<summary>Earlier study goals and original checklist</summary>

Earlier study goals include AWS Cloud Practitioner, Terraform Associate, CKA and CKAD. The [June snapshot](https://github.com/hemavardhan-midhtech/DevOps/blob/0515f23c6d10f53c6574506aa4ba1b16110d4626/README.md) preserves the original checklist and folder plan.

</details>
