# 06 · DevOps Lifecycle

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../AWS/README.md)

**Learning goal** — Follow a requirement from a backlog item to a production check.

Classes 76–88 · Lessons completed · Durations rounded by Udemy

## Class 76 Lifecycle overview

*1 min* · **Follow a change from a user need to evidence.**

A useful operational requirement names the user, the task and the outcome. For the monitor, an operator needs one trustworthy report per interval.

**Practice** — Write the requirement without choosing a tool first.

## Class 77 Optional lifecycle replay

*1 min* · **Look for the decision each stage supports.**

Use the replay to identify where a requirement becomes a test and when the team checks the outcome after release.

**Practice** — Record one unanswered question about the path from a backlog item to a running change.

## Class 78 Software development lifecycle

*13 min* · **Connect planning, design, implementation, testing and operation.**

A planned change needs an acceptance test and operational verification. Observed results can change what the team prioritizes next.

**Practice** — Map a duplicate report to a proposed lock, a contention test and a schedule check.

## Class 79 SDLC challenges

*6 min* · **Shorten the time between a mistake and its discovery.**

Late integration, unclear requirements and inconsistent environments delay feedback. A single manual run can miss behavior caused by scheduling.

**Practice** — Name one check that can run before release and one that requires a scheduled environment.

## Class 80 Agile delivery

*9 min* · **Use feedback to revise priorities.**

Small increments give stakeholders something concrete to inspect. New evidence can change the next item in the backlog without changing the overall goal.

**Practice** — Choose between a new dashboard and fixing contradictory reports. Explain which currently gives the operator more value.

## Class 81 Scrum framework

*12 min* · **Use a Sprint Goal to coordinate a short cycle of work.**

The Product Owner orders work, Developers plan and create the Increment, and the Scrum Master helps the team use Scrum effectively.

**Practice** — Propose one goal for making the monitoring report dependable.

## Class 82 Scrum events and artifacts

*13 min* · **Inspect the product and team process separately.**

The Sprint Review discusses results with stakeholders. The Retrospective improves how the team works. An Increment must meet the Definition of Done.

**Practice** — Identify a Review question and a Retrospective question for the same monitoring change.

## Class 83 Jira profile

*6 min* · **Use the right identity and workspace.**

A project can be inaccessible because the signed-in account lacks permission. Time zone and notification settings also affect coordination.

**Practice** — Check the intended site, profile and project access before creating any work item.

## Class 84 Jira Scrum project

*18 min* · **Turn a goal into observable acceptance criteria.**

A backlog orders possible work. The team selects a manageable set for a Sprint and updates the board as evidence becomes available.

**Practice** — Draft a story requiring one report in each of two intervals. List the evidence needed to close it.

## Class 85 DevOps responsibilities

*11 min* · **Make a change repeatable, observable and recoverable.**

Engineers connect source control, tests, deployments and feedback. A handoff should identify the deployed revision and recovery procedure.

**Practice** — Explain how another operator can tell which threshold is running.

## Class 86 Continuous integration

*12 min* · **Check small changes automatically.**

A useful pipeline tests each proposed change early. Syntax validation finds parsing errors while behavior tests verify outcomes under controlled inputs.

**Practice** — Run the offline test suite and explain why it expects a failure in one scenario.

## Class 87 Continuous delivery

*7 min* · **Keep a tested revision ready for production.**

Build and test the version that would be promoted. A release decision can determine when it reaches production.

**Practice** — Record which revision passed, who can release it and how to restore the previous version.

## Class 88 Continuous deployment

*4 min* · **Automate promotion only after required checks pass.**

An eligible change reaches production automatically. Verification and recovery still matter after rollout because tests cannot reproduce every environment.

**Practice** — Describe how to detect a missing report after deployment. A passing build alone cannot detect it.

## Check your understanding

A tested artifact is ready but the team chooses when to release it. Which practice fits?

<details>
<summary>Show answer</summary>

Continuous delivery. Continuous deployment would promote a qualifying change automatically. Both require verification.

</details>

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../AWS/README.md)
