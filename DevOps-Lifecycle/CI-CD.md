# Continuous integration, delivery and deployment

[Section 5](README.md) · Lessons 77–79 · [Previous · DevOps responsibilities](DevOps-Responsibilities.md)

![CI checks feed two alternative release paths, one with a release decision and one automated](images/CI-CD.svg)

## 77 · Continuous integration

**Integrate small changes frequently and test each change automatically.** If a check fails, fix the problem before promoting that revision. For the monitor, run these checks from the repository root in Bash on Linux or WSL.

```bash
(
  set -e
  for script in Projects/server-health/*.sh Projects/server-health/scripts/*.sh; do
    bash -n "$script"
  done
  bash Projects/server-health/test.sh
)
```

The syntax check looks for parsing errors. The [offline test](../Projects/server-health/test.sh) checks healthy, warning and failed scenarios. Running these commands locally demonstrates the checks a CI system could run.

## 78 · Continuous delivery

Keep a tested version ready to release. For example, package the scripts from one commit, verify them in a staging environment and record the rollback version. A team member can decide when to promote that version to production.

## 79 · Continuous deployment

An eligible change goes to production automatically after all required checks pass. The team needs reliable tests, monitoring and a recovery procedure. For this monitor, verify that the next scheduled report arrives and contains one complete summary.

| Decision | Continuous delivery | Continuous deployment |
| --- | --- | --- |
| Is the tested change ready? | Required checks pass | Required checks pass |
| What triggers the production release? | A release decision, often manual | Passing the automated release rules |
| What happens if tests fail? | Stop promotion | Stop promotion |

**Review question.** A pull request passes its tests and merges, but someone still has to approve production. Which approach does that illustrate? Continuous delivery, assuming the revision is ready to release.

This is a design exercise. The diagram does not represent a live deployment pipeline.

[Reference · Atlassian guide to CI and CD](https://www.atlassian.com/continuous-delivery/principles/continuous-integration-vs-delivery-vs-deployment)
