# Scrum framework and its elements

[Section 5](README.md) · Lessons 72–73 · [Previous: Agile](Agile.md)

## 72 · How Scrum works

**Scrum helps a team inspect results and adapt its plan while working toward a shared goal.** Transparency makes progress visible, inspection reveals gaps and adaptation changes the plan. The five values are commitment, focus, openness, respect and courage.

![A sample Sprint from planning through review and retrospective](images/Scrum.svg)

### Three accountabilities

| Accountability | Responsibility | Example |
| --- | --- | --- |
| Product Owner | Maximize product value and order the Product Backlog | Prioritize trustworthy reports over styling |
| Scrum Master | Help the team understand Scrum and improve its effectiveness | Help remove a blocker preventing a repeatable test |
| Developers | Plan and deliver a usable Increment that meets the Definition of Done | Implement locking, test it and document how to run it |

## 73 · Events, artifacts and commitments

The **Sprint** lasts one month or less and contains the other four events. The time limits below are maximums for a one-month Sprint. Shorter Sprints usually have shorter planning, review and retrospective meetings.

| Event | Timebox | Question to answer |
| --- | --- | --- |
| Sprint Planning | 8 hours | Why is this Sprint valuable, what can we deliver and how will we do it? |
| Daily Scrum | 15 minutes each working day | How should Developers adapt their plan to reach the Sprint Goal? |
| Sprint Review | 4 hours | What changed for stakeholders and what should we do next? |
| Sprint Retrospective | 3 hours | How can the team improve quality and the way it works? |

Backlog refinement is ongoing work. A team can refine items throughout the Sprint.

| Artifact | Commitment | Example |
| --- | --- | --- |
| Product Backlog | Product Goal | Give operators dependable evidence of server health |
| Sprint Backlog | Sprint Goal | Prevent concurrent monitor runs from writing competing reports |
| Increment | Definition of Done | A usable, reviewed change with passing tests and updated operating instructions |

## Practice Sprint · Proposed work

1. Select the [user story and acceptance criteria](Agile.md#example-user-story).
2. Reproduce contention using the [lock exercise](../Bash/Cron-and-Troubleshooting.md). Record the result of the second invocation.
3. Verify the next scheduled run and compare two intervals. Record the timestamps before declaring the schedule verified.
4. At the Review, ask the operator whether the report supports a recovery decision. At the Retrospective, discuss how to catch duplicate schedules earlier.

**Key distinction.** Acceptance criteria describe a specific story. The Definition of Done sets the common quality bar for an Increment. A completed Increment can be released before the Review.

[Source · The Scrum Guide](https://scrumguides.org/scrum-guide.html) · [Next lesson · Jira setup](../Git/Course.md#devops-lifecycle)
