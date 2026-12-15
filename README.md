# DevOps learning journal

I use this repository to track my [Udemy course](https://www.udemy.com/course/devops-for-beginners-docker-k8s-cloud-cicd-4-projects/), practice Git and document Linux troubleshooting.

**December 15, 2026** · Completed Essentials, Linux, Bash and Git lessons. Both pull requests in the [Git mini-project](https://github.com/hemavardhan-midhtech/sre-monitoring-git) are merged. Completed SDLC, Agile and Scrum. Jira is next.

[Daily log](DAILY.md) · [Lessons 1–41](Sessions.md) · [Git and lifecycle, 42–79](Git/Course.md)

[Completed topic guides](#completed-topics) · [12-week study plan](Resources/DevOps-Study-Guide.pdf) (includes future topics)

## Course map

| Section | Topic | Current review |
| --- | --- | --- |
| 1 | [Essentials, networking and tools](Sessions.md#essentials) | ✅ Completed |
| 2 | [Linux for DevOps](Sessions.md#linux) | ✅ Completed |
| 3 | [Bash for DevOps](Bash/README.md) | ✅ Completed |
| 4 | [Git and GitHub](Git/Course.md#git-and-github) | ✅ Lessons completed |
| 5 | [DevOps Lifecycle](DevOps-Lifecycle/README.md) | Through Scrum · Jira next |
| 6 | AWS Cloud | Not started |
| 7 | Azure Cloud | Not started |
| 8 | Terraform and infrastructure as code | Not started |
| 9 | Ansible configuration management | Not started |
| 10 | CI/CD with Azure DevOps | Not started |
| 11 | Docker | Not started |
| 12 | Kubernetes | Not started |
| 13 | Capstone project | Not started |

### Section 5 study notes

[SDLC](DevOps-Lifecycle/SDLC.md) · [Agile](DevOps-Lifecycle/Agile.md) · [Scrum](DevOps-Lifecycle/Scrum.md)

![Example Scrum Sprint for the server monitor](DevOps-Lifecycle/images/Scrum.svg)

## Completed topics

| Study guide | What to demonstrate |
| --- | --- |
| [Networking and tools](Essentials/docs/Networking-and-Tools.pdf) · 4 pages | Trace a browser request and distinguish a DNS issue from an HTTP error. |
| [Linux for DevOps](Linux/docs/Linux-for-DevOps.pdf) · 4 pages | Check the web host, service, permissions and logs. |
| [Bash scripting](Bash/docs/Bash-Scripting.pdf) · 3 pages | Turn those checks into a script with a meaningful exit code. |

These three PDFs come from the *DevOps & SRE Handbook*, pages 3–13.

**For a short demo**, start with the Bash workflow on page 2, run `bash Projects/server-health/test.sh` from the repository root and explain the warning and failure cases using the [monitoring lab](Projects/server-health/README.md).

## Separate course · SRE – The Big Picture

[Explore all 7 sections and 36 classes](SRE/docs/README.md) · [Open the 10-page revision PDF](SRE/docs/SRE-The-Big-Picture-Notes.pdf)

The guides cover reliability targets, release decisions, incident response, the SRE role and team adoption. Each section ends with a practice question and an answer.

[Six SRE practice guides](SRE/docs/README.md#practice-guides) cover interview questions, calculations, incidents, tools and DevOps collaboration.

## Practice projects

- [Git mini-project](Git/Server-Health-Mini-Project.md) · [PR #1](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/1) and [PR #2](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/2) merged. The practice repository now warns at 90% disk usage.

- [Bash health report](Bash/server_health.sh) checks a Linux web server and writes a private report.
- [Automated server health monitoring](Projects/server-health/README.md) adds log analysis, backups, scheduling and failure tests. [Project report (PDF)](Projects/server-health/docs/Automated_Server_Health_Monitoring_System.pdf) · [Editable report (Word)](Projects/server-health/docs/Automated_Server_Health_Monitoring_System.docx)

The course projects are Book Review App, The Epic Book, My React App and Personal Portfolio Template. I’ll link each project when its work is available here.

## Reference notes

These include earlier notes saved before this course review.

| Topic | Files |
| --- | --- |
| Linux | [Basics](Linux/Linux-Basics.md) · [Filesystem](Linux/File-System.md) · [Commands](Linux/Linux-Commands.md) · [Users](Linux/User-Management.md) · [Networking](Linux/Networking.md) · [Troubleshooting](Linux/Troubleshooting.md) |
| Bash | [Topic index](Bash/README.md) · [Variables](Bash/Variables.md) · [Loops](Bash/Arrays-and-Loops.md) · [Reports](Bash/Reports.md) · [Conditions](Bash/Conditions.md) · [Functions](Bash/Functions.md) · [Cron](Bash/Cron-and-Troubleshooting.md) |
| Git | [Basics](Git/Git-Basics.md) · [Commands](Git/Git-Commands.md) · [Interactive guide (HTML)](Git/Git_Commands_Color_Enhanced.html) · [Branches](Git/Branching.md) · [Merge strategies](Git/Merge-Strategies.md) · [GitHub workflows](Git/GitHub-Workflows.md) |
| AWS | [IAM](AWS/IAM.md) · [EC2](AWS/EC2.md) · [VPC](AWS/VPC.md) · [S3](AWS/S3.md) · [RDS](AWS/RDS.md) · [CloudWatch](AWS/Cloudwatch.md) · [Architecture](AWS/architecture-diagrams/Diagrams.md) |

## How the skills connect

1. [Linux for Bash](Linux/Linux-for-Bash.md) — turn a disk reading into a script.
2. [Linux for SRE](Linux/Linux-for-SRE.md) — investigate an unavailable website.
3. [Bash for SRE](Bash/Bash-for-SRE.md) — interpret the six monitoring checks.
4. [Git for SRE](Git/Git-for-SRE.md) — trace an alert rule to a code change.

## Study goals

Earlier study goals include AWS Cloud Practitioner, Terraform Associate, CKA and CKAD. The [June snapshot](https://github.com/hemavardhan-midhtech/DevOps/blob/0515f23c6d10f53c6574506aa4ba1b16110d4626/README.md) preserves the original checklist and folder plan.
