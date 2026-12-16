# 06 · Adopting SRE

[Previous](05-The-SRE-role.md) · [Course index](README.md) · [Next](07-Review-and-next-steps.md)

**Learning goal** — Plan a pilot, choose a team structure and explain how to evaluate adoption.

## Topics

| Class and topic | Time | Overview |
| --- | --- | --- |
| [30 · First steps](#class-30-first-steps) | 4:25 | Start with one measurable service and one team that can act on the result. |
| [31 · Groundwork](#class-31-groundwork) | 1:25 | Make ownership, escalation and release decisions easy to find. |
| [32 · Team structures](#class-32-team-structures) | 14:42 | Choose a team structure based on where expertise and decision authority are needed. |
| [33 · Adoption challenges](#class-33-adoption-challenges) | 2:35 | Use a small pilot to demonstrate value and expose obstacles. |

## Class 30 First steps

*4:25* · [Back to topics](#topics)

**Overview** — Start with one measurable service and one team that can act on the result. Select a service with a clear user journey and a team willing to improve it. Measure current behavior. Bring product, engineering, operations and support together to agree on customer commitments, internal objectives and an error budget.

**Example** — Start with checkout completion. Review a month of data, resolve gaps in measurement and agree on what to do when failures consume the budget quickly.

**Practice** — Choose one service for a pilot. Record its owner, baseline, customer action and review date.

## Class 31 Groundwork

*1:25* · [Back to topics](#topics)

**Overview** — Make ownership, escalation and release decisions easy to find. Explain why SRE is being introduced and how decisions will change. Publish ownership, communication channels, objectives and release rules. Establish blameless reviews and dedicate time to automation.

**Example** — Write a one-page service guide with its owner, dashboard, escalation contact, rollback procedure and conditions for pausing releases.

| Decision | Example owner | Evidence |
| --- | --- | --- |
| Pause rollout | Release owner | Canary comparison and decision log |
| Coordinate recovery | Incident lead | Timeline and recovery checks |
| Prevent recurrence | Service team | Tracked fix and regression test |

**Practice** — Write down who can pause a release, who provides support and where the recovery steps live.

## Class 32 Team structures

*14:42* · [Back to topics](#topics)

**Overview** — Choose a team structure based on where expertise and decision authority are needed. A consulting team spreads expertise quickly but may lack influence over daily priorities. An operations team brings production knowledge and needs time to build software. Embedded SREs work closely with developers but can become isolated. Rotations spread experience across teams.

**Example** — A guild lets engineers in different teams compare incidents and agree on standards. It complements the reporting structure. A small company might begin with one consulting group and embed specialists later.

**Practice** — For two teams running the same infrastructure, compare shared support with an embedded SRE. Identify who owns incidents in each arrangement.

## Class 33 Adoption challenges

*2:35* · [Back to topics](#topics)

**Overview** — Use a small pilot to demonstrate value and expose obstacles. Leaders may hesitate to fund prevention. Teams may fear extra approval steps, and experienced hires may be scarce. A pilot can demonstrate benefits and help existing engineers learn the role. Renaming a team alone leaves its workload unchanged.

**Example** — Compare time spent on recurring tickets, customer failures and release frequency before and after the pilot. Discuss the results before expanding.

**Practice** — Name one obstacle to the pilot. Pick a metric that would show whether a change helped after four weeks.

## Compare ways to organize the team

| Model | Useful when | Watch for |
| --- | --- | --- |
| Dedicated team | Services share operational needs | A central queue can slow decisions. |
| Consulting | Several teams need guidance | Advice needs a named implementer. |
| Existing operations team | Production expertise is already available | Interruptions can crowd out engineering work. |
| Embedded engineers | Deep product knowledge matters | Specialists can lose contact with peers. |
| Rotations and guilds | Teams want to exchange knowledge | Keep explicit service ownership between rotations. |

## Check your understanding

Three product teams want help defining objectives, but each already owns on-call. Where could they start?

<details>
<summary>Show answer</summary>

A consulting group can facilitate the first service reviews while each product team keeps ownership. Use a shared forum to compare results. Revisit the structure if a team needs continuous hands-on support.

</details>

[Previous](05-The-SRE-role.md) · [Course index](README.md) · [Next](07-Review-and-next-steps.md)
