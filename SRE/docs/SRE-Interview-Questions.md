# SRE interview practice

[Practice index](README.md#practice-guides) · 21 questions across seven sections

Answer each question aloud first. Use the example answers to check your reasoning. Describe the WSL project as a lab and keep hypothetical examples separate from work experience.

## 1 · [Foundations](01-Foundations.md)

**1. How would you explain SRE to a product manager?**

SRE uses software and operating practices to keep customer tasks dependable as demand changes. For a store I would measure completed purchases and use the results to guide release decisions.

**2. Why can uptime be misleading?**

A homepage can load while checkout times out. A useful measure follows the customer until the order is confirmed.

**3. What makes an operational task an engineering opportunity?**

Look for a recurring action with predictable inputs and a testable result. The lab turns six manual checks into a repeatable report with explicit exit codes.

## 2 · [Reliability](02-Measuring-reliability.md)

**4. How do SLI, SLO and SLA differ?**

An SLI measures actual service behavior. An SLO sets a target over a window. An SLA defines an agreed commitment and may specify remedies. Compare them only after checking their measurement rules.

**5. What does 99.9% mean for 100,000 eligible attempts?**

Up to 100 may be bad. If 70 fail, 30 remain at that volume. [Work through the calculation](SLI-SLO-SLA-Calculations.md).

**6. Why avoid a universal five-nines target?**

The cost of additional resilience depends on the task and its consequences. A payment confirmation and a monthly report can justify different recovery investments.

## 3 · [Principles](03-SRE-principles.md)

**7. How would you identify toil?**

Record frequency, duration and whether the work creates a lasting improvement. Fifteen minutes repeated four times daily across five days costs five hours a week.

**8. When should automation stop?**

Stop when recovery cannot be verified, a retry limit is reached or further actions might increase impact. Preserve evidence and escalate with the failed check.

**9. How do you limit deployment risk?**

Test a known artifact, expose a small traffic share, compare user outcomes with the previous version and define when to stop before rollout begins.

## 4 · [Practices](04-SRE-practices.md)

**10. Which four signals would you check first?**

Traffic, latency, errors and saturation. Compare them with a baseline and separate affected versions or regions to narrow the investigation.

**11. What comes first during an incident?**

Confirm impact and coordinate a safe mitigation. Assign communication and investigation responsibilities. Verify recovery with the affected task before moving to deeper analysis.

**12. What makes a postmortem useful?**

Separate observations from hypotheses and assign measurable follow-ups. In the [lab review](Incident-Postmortem.md), duplicate schedules were confirmed while the backup failure remained unexplained.

## 5 · [The role](05-The-SRE-role.md)

**13. How does an SRE balance on-call and coding?**

Track interruption volume and reserve time for recurring problems. A useful improvement reduces repeated pages or recovery time without hiding real failures.

**14. How would you demonstrate troubleshooting skill?**

Explain a symptom, your first hypothesis, what you measured and how the evidence changed your view. A standalone backup succeeding narrows the investigation but leaves the original cause open.

**15. How would you communicate uncertainty?**

“Manual checks passed. Scheduled execution remains unverified. I will compare the next two report timestamps and update the team after the second interval.”

## 6 · [Adoption](06-Adopting-SRE.md)

**16. How would you introduce SRE to a small team?**

Select a measurable journey, agree on ownership, collect a baseline and define an objective with product and engineering. Evaluate the pilot before expanding.

**17. When would you embed an SRE?**

Embed when the service needs deep context and daily collaboration. Use shared reviews to avoid isolating specialists across teams.

**18. How would you show the pilot helped?**

Compare user failures, time spent on recurring work and release frequency under comparable demand. Check whether improvements persisted across more than one release.

## 7 · [Review](07-Review-and-next-steps.md)

**19. What happens if the error budget is exhausted?**

Follow the agreed release policy. Limit risky changes, prioritize recovery and allow necessary fixes through the appropriate review process.

**20. What should leaders and engineers each own?**

Leaders protect capacity and clarify priorities. Engineers measure outcomes, implement safeguards and show whether those changes worked.

**21. What does the six-check lab prove?**

It demonstrates classification of healthy, warning and failed results in controlled conditions. A monthly availability claim requires a defined population and measurements over the full window.
