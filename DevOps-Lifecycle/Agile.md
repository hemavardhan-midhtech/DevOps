# Agile software development

[Section 6](README.md) · Lesson 80 · [Next: Scrum](Scrum.md)

**Deliver a small useful change, observe what happens and use the result to decide what to do next.** The team can change its plan while keeping the user’s goal in view.

![A first monitoring report leads to feedback and a revised plan](images/Agile.svg)

## Four values in practice

| Emphasis | What it looks like in the monitoring lab |
| --- | --- |
| People working together | Ask the operator which part of the report was confusing. |
| Working software | Demonstrate a report that correctly identifies a failed backup. |
| Customer collaboration | Let the operator define what a useful warning should contain. |
| Responding to change | Move overlap prevention ahead of cosmetic dashboard improvements when conflicting summaries appear. |

Plans, documentation and tools still support the team. For example, a short runbook makes the demonstration repeatable for another operator.

## Example user story

As an on-call engineer, I want a single consistent report for each scheduled check so I can decide whether a backup needs attention.

**Acceptance criteria**

- A normal run creates one complete summary.
- A competing invocation skips while the first run holds the shared lock.
- Once the lock is released, the next invocation can run.
- A missing sample configuration produces a failed backup and a nonzero exit status.

**Review question.** If reports stop arriving after the change, what should the team investigate next?

Check the schedule, running process and lock state. An independent freshness check would help detect silence. Discuss the evidence with the operator before choosing the next improvement.

[Source · Agile Manifesto](https://agilemanifesto.org/) · [Lab evidence](../SRE/docs/Incident-Postmortem.md)
