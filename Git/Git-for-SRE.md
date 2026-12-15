# How Git helps an SRE investigate changes

[Study map](../README.md) · [Git lessons](Course.md)

**Scenario.** A disk warning appears at exactly 80%. Did someone change the threshold, or are two scripts using different comparisons?

## Trace the behavior

From the repository root, inspect the files without changing your checkout.

~~~bash
git grep -n -e '-ge' -e '-gt' -- Bash/server_health.sh Projects/server-health/scripts/disk_check.sh
git log --oneline -- Projects/server-health/scripts/disk_check.sh
git log -1 -p -- Projects/server-health/scripts/disk_check.sh
git blame -- Projects/server-health/scripts/disk_check.sh
~~~

The short monitor uses `-gt` and the lab uses `-ge`. History shows when each comparison entered the repository. Confirm the deployed revision before attributing an incident to a commit. A newer commit on GitHub may still be waiting for release.

## Review a proposed fix

1. Agree whether exactly 80% should warn. Write expected results for 79, 80 and 81 before editing.
2. Start from a clean working tree. Use a separate branch for the change and its tests.
3. Run `bash Projects/server-health/test.sh`. The existing healthy fixture uses 42%, so add a boundary case to exercise the actual comparison. The [conditions exercise](../Bash/Conditions.md) shows the expected results.
4. Read `git diff --cached` after staging only the intended files. Keep local reports, credentials and configuration out of Git.
5. In the pull request, include the symptom, expected behavior, test output and how to undo the change.

## During recovery

Record the last known good release and the deployed commit. If the team decides to reverse a shared commit, use a reviewed revert that preserves history. Follow the deployment procedure and repeat the failed probe. A Git revert alone does not change a running server.
