# SRE and DevOps in one release

[Practice index](README.md#practice-guides) · [DevOps lifecycle notes](../../Git/Course.md#devops-lifecycle)

**DevOps** describes ways for development and operations to share responsibility for delivering and running software. **Site reliability engineering** applies software engineering to operational problems and gives teams measurable reliability objectives. One team can practice both. Actual job boundaries vary.

| Decision | DevOps contribution | SRE contribution |
| --- | --- | --- |
| What should we improve? | Bring product, development and operations together around a user need. | Define a measurable good outcome and an acceptable failure allowance. |
| Is the change ready? | Build once, automate tests and review the change. | Test failure paths, set rollout stop conditions and prepare recovery. |
| Can we expand the rollout? | Automate delivery of the tested version in stages. | Compare impact on users, latency and budget consumption. |
| How do we recover? | Coordinate the team and use a repeatable deployment path. | Identify the affected population, limit harm and verify the user journey. |
| What should change afterward? | Feed findings into the backlog and delivery process. | Track prevention work and check whether recurrence decreases. |

## Worked example · the disk warning

The lab expects a warning at 80% disk usage. A change from `-ge` to `-gt` would silently move the first integer warning to 81%.

1. **Agree on behavior.** Document that 79% is healthy and 80% and 81% warn. This threshold is an operational rule. A customer SLO would measure a user outcome over time.
2. **Review the change.** Use a branch and pull request to add repeatable boundary tests. Run them alongside the existing tests.
3. **Measure the result.** Verify the check triggers when expected. Separately assess whether a warning provides enough time to act before service impact.
4. **Learn from false alarms.** Compare growth rate and free capacity before revising the rule. Keep the policy and tests in sync.

**Interview prompt.** Can a team ship faster and improve reliability together? Yes. Small, tested releases reduce the amount of change to investigate, while monitoring and a rehearsed rollback reduce time spent recovering. Check both delivery time and customer failure rate to see whether the change helped.

[Practice the Git workflow](../../Git/Server-Health-Mini-Project.md)
