# 06 · DevOps Lifecycle

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../AWS/README.md)

**Learning goal** — Follow a requirement from a backlog item to a production check.

Classes 76–88 · Lessons completed · Durations rounded by Udemy

## Topics

| Class and topic | Time | Overview |
| --- | --- | --- |
| [76 · Lifecycle overview](#class-76-lifecycle-overview) | 1 min | Follow a change from a user need to evidence. |
| [77 · Optional lifecycle replay](#class-77-optional-lifecycle-replay) | 1 min | Look for the decision each stage supports. |
| [78 · Software development lifecycle](#class-78-software-development-lifecycle) | 13 min | Connect planning, design, implementation, testing and operation. |
| [79 · SDLC challenges](#class-79-sdlc-challenges) | 6 min | Shorten the time between a mistake and its discovery. |
| [80 · Agile delivery](#class-80-agile-delivery) | 9 min | Use feedback to revise priorities. |
| [81 · Scrum framework](#class-81-scrum-framework) | 12 min | Use a Sprint Goal to coordinate a short cycle of work. |
| [82 · Scrum events and artifacts](#class-82-scrum-events-and-artifacts) | 13 min | Inspect the product and team process separately. |
| [83 · Jira profile](#class-83-jira-profile) | 6 min | Use the right identity and workspace. |
| [84 · Jira Scrum project](#class-84-jira-scrum-project) | 18 min | Turn a goal into observable acceptance criteria. |
| [85 · DevOps responsibilities](#class-85-devops-responsibilities) | 11 min | Make a change repeatable, observable and recoverable. |
| [86 · Continuous integration](#class-86-continuous-integration) | 12 min | Check small changes automatically. |
| [87 · Continuous delivery](#class-87-continuous-delivery) | 7 min | Keep a tested revision ready for production. |
| [88 · Continuous deployment](#class-88-continuous-deployment) | 4 min | Automate promotion only after required checks pass. |

## Class 76 Lifecycle overview

*1 min* · [Back to topics](#topics)

**Overview** — Follow a change from a user need to evidence. A useful operational requirement names the user, the task and the outcome. For the monitor, an operator needs one trustworthy report per interval.

**Example** — A user asks for fewer duplicate alerts. Define how to count duplicates before choosing a code change.

**Practice** — Write the requirement without choosing a tool first.

## Class 77 Optional lifecycle replay

*1 min* · [Back to topics](#topics)

**Overview** — Look for the decision each stage supports. Use the replay to identify where a requirement becomes a test and when the team checks the outcome after release.

**Example** — Pause at a test result and ask what would block the release. Then find the evidence that would allow it to proceed.

**Practice** — Record one unanswered question about the path from a backlog item to a running change.

## Class 78 Software development lifecycle

*13 min* · [Back to topics](#topics)

**Overview** — Connect planning, design, implementation, testing and operation. A planned change needs an acceptance test and operational verification. Observed results can change what the team prioritizes next.

**Example** — For a monitor change, plan the warning rule, design the comparison, implement it, test the boundary, release it and inspect the next report.

**Practice** — Map a duplicate report to a proposed lock, a contention test and a schedule check.

## Class 79 SDLC challenges

*6 min* · [Back to topics](#topics)

**Overview** — Shorten the time between a mistake and its discovery. Late integration, unclear requirements and inconsistent environments delay feedback. A single manual run can miss behavior caused by scheduling.

**Example** — If a missing configuration file first appears during deployment, add a clean-checkout test earlier in the workflow.

**Practice** — Name one check that can run before release and one that requires a scheduled environment.

## Class 80 Agile delivery

*9 min* · [Back to topics](#topics)

**Overview** — Use feedback to revise priorities. Small increments give stakeholders something concrete to inspect. New evidence can change the next item in the backlog without changing the overall goal.

**Example** — Start with one readable disk warning. Ask the on-call engineer whether it gives enough context before adding more alert types.

**Practice** — Choose between a new dashboard and fixing contradictory reports. Explain which currently gives the operator more value.

## Class 81 Scrum framework

*12 min* · [Back to topics](#topics)

**Overview** — Use a Sprint Goal to coordinate a short cycle of work. The Product Owner orders work, Developers plan and create the Increment, and the Scrum Master helps the team use Scrum effectively.

**Example** — A Sprint Goal could be “An operator can tell from one report whether backup failed.” The work may include a test fixture, report formatting and a runbook.

**Practice** — Propose one goal for making the monitoring report dependable.

## Class 82 Scrum events and artifacts

*13 min* · [Back to topics](#topics)

**Overview** — Inspect the product and team process separately. The Sprint Review discusses results with stakeholders. The Retrospective improves how the team works. An Increment must meet the Definition of Done.

**Example** — During the Review, demonstrate a failed backup. During the Retrospective, discuss why the team discovered a missing fixture late.

| Scrum event | Question | Example outcome |
| --- | --- | --- |
| Sprint Planning | What can we deliver and why? | A goal and a plan for backup visibility |
| Daily Scrum | What needs adjustment today? | Developers pair on the failing test |
| Sprint Review | Does the result meet user needs? | Operator requests a clearer failure message |
| Sprint Retrospective | How can we improve the way we work? | Prepare the test fixture during planning |

**Practice** — Identify a Review question and a Retrospective question for the same monitoring change.

## Class 83 Jira profile

*6 min* · [Back to topics](#topics)

**Overview** — Use the right identity and workspace. A project can be inaccessible because the signed-in account lacks permission. Time zone and notification settings also affect coordination.

**Example** — If the expected board is missing, check the signed-in account, project and board filters before creating a duplicate workspace.

**Practice** — Check the intended site, profile and project access before creating any work item.

## Class 84 Jira Scrum project

*18 min* · [Back to topics](#topics)

**Overview** — Turn a goal into observable acceptance criteria. A backlog orders possible work. The team selects a manageable set for a Sprint and updates the board as evidence becomes available.

**Example** — A useful ticket says “Given a missing test configuration, when the monitor runs, the report names the failed backup and returns status 2.”

**Practice** — Draft a story requiring one report in each of two intervals. List the evidence needed to close it.

## Class 85 DevOps responsibilities

*11 min* · [Back to topics](#topics)

**Overview** — Make a change repeatable, observable and recoverable. Engineers connect source control, tests, deployments and feedback. A handoff should identify the deployed revision and recovery procedure.

**Example** — Developers define the error behavior, operations checks how it appears during an incident and both agree on a rollback test.

**Practice** — Explain how another operator can tell which threshold is running.

## Class 86 Continuous integration

*12 min* · [Back to topics](#topics)

**Overview** — Check small changes automatically. A useful pipeline tests each proposed change early. Syntax validation finds parsing errors while behavior tests verify outcomes under controlled inputs.

**Example** — A proposed change that hides a backup failure should fail the simulated missing-configuration test before review is complete.

```mermaid
flowchart TD
    Change["Proposed change"] --> Test{"Build and tests pass?"}
    Test -->|No| Fix["Correct the change"]
    Fix --> Change
    Test -->|Yes| Build["Versioned artifact"]
    Build --> Approval{"Manual production approval required?"}
    Approval -->|Yes| Wait["Wait for approval"]
    Wait -->|Approved| Release["Deploy tested artifact"]
    Approval -->|No| Release
    Release --> Check{"Service healthy?"}
    Check -->|Yes| Watch["Continue monitoring"]
    Check -->|No| Stop["Pause rollout and assess rollback"]
```

**Practice** — Run the offline test suite and explain why it expects a failure in one scenario.

## Class 87 Continuous delivery

*7 min* · [Back to topics](#topics)

**Overview** — Keep a tested revision ready for production. Build and test the version that would be promoted. A release decision can determine when it reaches production.

**Example** — A tested build is ready for release. An operator approves the production rollout after checking the deployment window and rollback plan.

**Practice** — Record which revision passed, who can release it and how to restore the previous version.

## Class 88 Continuous deployment

*4 min* · [Back to topics](#topics)

**Overview** — Automate promotion only after required checks pass. An eligible change reaches production automatically. Verification and recovery still matter after rollout because tests cannot reproduce every environment.

**Example** — A passing build reaches a small group automatically. An increase in failed transactions pauses expansion while the team checks the release.

| Practice | What happens automatically? | Production decision |
| --- | --- | --- |
| Continuous integration | Build and test changes | Separate release step |
| Continuous delivery | Prepare a releasable version | A person can choose when to release |
| Continuous deployment | Release qualifying changes | Automated checks control promotion |

**Practice** — Describe how to detect a missing report after deployment. A passing build alone cannot detect it.

## Check your understanding

A tested artifact is ready but the team chooses when to release it. Which practice fits?

<details>
<summary>Show answer</summary>

Continuous delivery. Continuous deployment would promote a qualifying change automatically. Both require verification.

</details>

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../AWS/README.md)
