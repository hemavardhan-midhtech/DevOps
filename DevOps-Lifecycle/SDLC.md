# Software development lifecycle

[Section 6](README.md) · Lessons 76–79 · [Next: Agile](Agile.md)

## 76–77 · Introduction and optional replay

Start with a user need. An operator wants one trustworthy summary of each scheduled server check. Use the optional replay to review where a team should catch a problem before it reaches users.

## 78 · How a change reaches users

**The SDLC connects a requirement to evidence that the delivered change works.** Teams may combine or revisit these activities. This example groups them into six stages.

![Six SDLC stages with feedback from operations to planning](images/SDLC.svg)

| Stage | Monitoring example | Evidence to look for |
| --- | --- | --- |
| Plan | Agree on one complete report per scheduled interval | Written acceptance criteria |
| Design | Choose a shared lock and decide what happens when another run is active | A documented skip rule |
| Build | Wrap the script with `flock -n` | Reviewed command and shared lock path |
| Test | Start a second attempt while the first holds the lock | The second attempt skips without writing another report |
| Deploy | Install one scheduled entry in the lab | One matching entry in `crontab -l` |
| Operate | Compare reports and backups across two intervals | Timestamps, complete summaries and matching backups |

## 79 · Where problems enter the lifecycle

- **Unclear requirements.** “The script works” leaves overlap undefined. Specify the expected result when a second run starts.
- **Late feedback.** A single manual run cannot expose every scheduling problem. Add the [lock exercise](../Bash/Cron-and-Troubleshooting.md) during testing.
- **Environment differences.** Cron can start with a different working directory. Check paths and permissions under the scheduled account.
- **Missing evidence.** A healthy manual result does not establish that future runs will occur. Check report freshness separately.

**Review question.** Does the successful manual run close the original issue?

No. It confirms that the checks passed together once. Scheduled verification remains open, and the original backup failure has no confirmed cause.

[Further reading · IBM overview of the SDLC](https://www.ibm.com/think/topics/sdlc)
