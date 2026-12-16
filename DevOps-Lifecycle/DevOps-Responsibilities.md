# What a DevOps engineer does

[Section 6](README.md) · Lesson 85 · [Previous · Jira](Jira.md) · [Next · CI/CD](CI-CD.md)

**A change is easier to operate when the team knows what changed, how it was tested and how to recover.** DevOps engineers help developers and operators build those checks into everyday work.

| Stage | Responsibility | Example from the monitoring project |
| --- | --- | --- |
| Plan | Agree on expected behavior | Define exactly when the disk warning should start. |
| Develop | Keep changes traceable | Review the [threshold change](../Git/Server-Health-Mini-Project.md) and its reason. |
| Test | Automate repeatable checks | Simulate readings just below, at and above the limit. |
| Release | Identify the tested revision and recovery path | Record the commit and previous working version before rollout. |
| Operate | Check the result in its real environment | Confirm the scheduled run wrote a fresh report. |
| Improve | Turn recurring problems into backlog items | Propose a freshness check for missed reports. |

## Example handoff

The Git practice copy warns at **90%**. The original monitor in this repository warns at **80%**. When a warning differs between environments, first identify the deployed revision and configuration. Then reproduce the same input against both versions.

**SRE connection.** A passing test validates a rule. To assess reliability, also measure whether operators receive a useful report on time and can respond before capacity runs out.
