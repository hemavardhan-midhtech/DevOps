# Daily practice log

## 2026-12-30

- Course checkpoint: completed through [198 · Understanding inventory](Ansible/README.md#class-198-understanding-inventory), based on the learner’s report.
- Completed [Terraform 179–188](Terraform/README.md#class-179-multi-cloud-setup-in-terraform): multi-cloud and multi-region configurations, React infrastructure, inputs, conditionals, functions, reusable modules and the VNet/VM guided lecture.
- Completed [Ansible 189–198](Ansible/README.md#class-189-ansible-configuration-management): configuration management, tool selection, Linux and WSL setup, development workflow, SSH and inventory.
- Added original class notes, sample infrastructure/module code and a local inventory exercise. These examples are suggested practice, not confirmed executions.
- Next lesson · 199 · Configure passwordless SSH using Terraform. Assignments and quizzes remain unconfirmed. Numbering follows the December 28 player baseline and public curriculum; direct player access was unavailable today.

## 2026-12-29

- Completed Terraform [170–174](Terraform/README.md#class-170-installing-terraform) covering installation, the first configuration, Azure authentication, storage accounts and resource references.
- Completed [175–178](Terraform/README.md#class-175-debugging-terraform) covering troubleshooting, state and providers.
- Next lesson · 179 · Multi-cloud setup in Terraform.

## 2026-12-28

### DevOps project · DailyWorks

- Worked on the full-stack application and integrated the 24-hour activity calendar with end-of-day reporting.
- Added a continuous integration workflow and automated tests. Reviewed and merged changes through pull requests.
- Added weekly analytics and productivity reports.
- Course checkpoint remains [169 · Why Terraform?](Terraform/README.md#class-169-why-terraform). Today's focus was project work.

## 2026-12-26

- Week ending Saturday, December 26 · Completed [Azure Cloud, 156–166](Azure/README.md) and [Terraform, 167–169](Terraform/README.md#class-169-why-terraform). Reviewed identity, resource groups, networking, compute, storage, databases and infrastructure as code.
- Next lesson · 170 · Installing Terraform. This weekly entry records the progress reported on December 28.

## 2026-12-17

- Completed AWS lessons through [121 · Virtual Private Cloud](AWS/classes/120-124-Networking.md#class-121-virtual-private-cloud). Topics covered include [S3 and EBS](AWS/classes/113-119-Storage.md), network troubleshooting, VPCs, subnets and CIDR ranges.
- Completed [122–124 · VPC routing and access controls](AWS/classes/120-124-Networking.md#class-122-routes-internet-gateways-and-nat) and [125–131 · Compute, EC2, SSH and Apache](AWS/classes/125-132-Compute.md#class-125-aws-compute-choices).
- Completed the remaining [AWS lessons](AWS/classes/README.md) through the Book Review deployment, covering React, RDS, load balancing, scaling and high availability. Recorded retrospectively on December 28.
- Review goal — Revisit [two-tier deployment, debugging and the final application](AWS/classes/146-152-Applications.md) and trace a review from the browser to persistent storage.

## 2026-12-16

- Started [AWS Cloud](AWS/README.md). The current Udemy outline places it in Section 7. [Lessons 89–96](AWS/classes/89-96-Foundations.md) cover cloud fundamentals.
- Completed [AWS classes 107–112](AWS/classes/107-112-Regions-and-IAM.md) covering Regions, Availability Zones, authentication, authorization, users, groups, roles and IAM policies.
- Reached [Amazon S3](AWS/classes/113-119-Storage.md#class-113-s3-object-storage). [Revision and CLI practice](AWS/S3.md).

## 2026-12-15

- Completed [Git and GitHub lessons 42–66](Git/Course.md) after Essentials, Linux and Bash.
- Published the [Git mini-project](https://github.com/hemavardhan-midhtech/sre-monitoring-git). Both [PR #1](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/1) and [PR #2](https://github.com/hemavardhan-midhtech/sre-monitoring-git/pull/2) merged. The second merge resolved a conflict between 85% and 90% with AI assistance.
- Verified the [practice results](Git/Server-Health-Mini-Project.md). The warning starts at 90% in the practice copy. The original monitor remains at 80%.
- Completed the [server monitoring lab](Projects/server-health/README.md) in Ubuntu on WSL. I found duplicate cron entries and traced the backup separately. The locked manual run passed all six checks.
- Follow up by checking the locked schedule across two intervals.
- Completed [Section 5 · DevOps Lifecycle](DevOps-Lifecycle/README.md), lessons 67–79. Covered SDLC, Agile, Scrum, Jira setup, DevOps responsibilities, continuous integration, continuous delivery and continuous deployment. AWS Cloud is next.

## 2026-12-14

- Reviewed DevOps fundamentals, Linux and shell scripting. The [lesson index](Sessions.md) connects the topics to practical commands. [View the topic guides](README.md#completed-topics).
- Completed the separate course [SRE – The Big Picture](SRE/docs/README.md). [Revision PDF](SRE/docs/SRE-The-Big-Picture-Notes.pdf)

## How I record each study day

Add the date, lesson numbers, a change or test, its observed result and the next step above. Update the review column in the [course map](README.md) when a section changes. Keep private data and raw logs out of commits.

From an up-to-date checkout, inspect the changes and stage only the files worked on. Adapt the example message to the actual work.

```bash
git status -sb
git diff
git add DAILY.md
git diff --cached
git commit -m "Document the Git history exercise and its result"
git push origin HEAD
git log -1 --oneline
```

If working on a practice branch, open a pull request and merge after review. Save the resulting commit link with the day's update.
