# Jira and sprint planning

[Section 5](README.md) · [Previous · Scrum](Scrum.md) · [Next · DevOps responsibilities](DevOps-Responsibilities.md)

## 74 · Account and profile

Use the account invited to the correct Jira site. Check the display name teammates will see, the time zone used for planning and your notification preferences. Confirm you can access the team’s workspace and board before creating new work.

## 75 · Organize a Scrum project

**Start with an outcome the team can verify.** In this example the operator needs one trustworthy health report every five minutes.

![Illustrative Jira board showing three monitoring tasks at different stages](images/Jira.svg)

1. Choose a Scrum template for the practice project. Check who can edit work items and manage sprints.
2. Add the story below to the backlog. Break it into tasks for scheduling, lock testing and verification.
3. Order the backlog by user impact. During planning, agree on the Sprint Goal and select work that fits the team’s capacity.
4. Update the board as work progresses. Attach test output and review the result against the acceptance criteria before closing the story.

### Sample story · Prevent duplicate health reports

As an on-call engineer, I want a single complete report per scheduled interval so I can tell whether the backup succeeded.

| Acceptance criterion | Evidence to attach |
| --- | --- |
| Only one monitor schedule exists | Sanitized output from `crontab -l` |
| A second run skips while the first holds the lock | Result of the [lock exercise](../Bash/Cron-and-Troubleshooting.md) |
| Two consecutive intervals each produce one report and one backup | File timestamps and matching summaries |

**Review question.** Can the story close after one successful manual run? No. The schedule still needs separate verification. The board above illustrates planning, and the [lab record](../SRE/docs/Incident-Postmortem.md) documents the actual results.

[Reference · Atlassian Scrum tutorial](https://www.atlassian.com/agile/tutorials/how-to-do-scrum-with-jira)
