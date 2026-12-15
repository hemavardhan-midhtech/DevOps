# 02 · Measuring reliability

[Previous](01-Foundations.md) · [Course index](README.md) · [Next](03-SRE-principles.md)

**Learning goal** — Define an indicator, choose an objective and use an error budget to evaluate a release.

## Class 04 Customer expectations

*4:41* · **Define a good result in terms the customer would recognize.**

Reliability depends on the task and the circumstances. A customer expects a payment result quickly. The same customer might accept an overnight wait for a monthly statement. Define success separately for each task.

**Example** — For checkout, a good outcome might require one correct order, one charge and confirmation within two seconds.

## Class 05 Measuring reliability

*4:28* · **Count every eligible attempt, including those that never returned a response.**

A service level indicator (SLI) is a measured result. For a request-based SLI, divide good events by eligible events and multiply by 100. Decide how to count retries, timeouts and invalid requests before measuring.

**Example** — If 9,970 of 10,000 eligible checkouts finish correctly in time, the SLI is 99.7%. Counting only responses could hide requests that timed out.

## Class 06 The good, the bad and the ugly

*1:57* · **Distinguish the actual result, the internal target and the external commitment.**

Compare three things. What did users experience? What did the team aim for? What did the provider promise? The SLI answers the first question, the service level objective (SLO) the second and the service level agreement (SLA) the third.

**Example** — A measured 99.7% misses a 99.9% internal goal. It could still meet a 99.5% commitment if both use the same rules.

## Class 07 The highest reliability level

*4:54* · **Compare the value of another nine with the cost of achieving it.**

Five nines means 99.999%. Each extra nine reduces the allowed failure fraction tenfold. Redundancy, automated recovery and extensive tests cost time and money. Estimate how much customers benefit from that improvement.

**Example** — For continuous time-based availability over 30 days, 99.9% allows 43 minutes 12 seconds of downtime. Five nines allows about 26 seconds.

## Class 08 The minimum reliability level

*2:45* · **Read the measurement rules and remedies before interpreting an agreement.**

Identify the lowest level customers can accept. An SLA can formalize a commitment, specify the measurement period and describe remedies. Read the exclusions carefully. Some user expectations may go beyond the contract.

**Example** — A monthly average might meet the agreement even if every outage happens during a busy sale. Check peak-hour results separately.

## Class 09 The desired reliability level

*4:52* · **Give the objective a threshold and a time window.**

Choose an SLO based on real usage, current performance and the cost of improvement. A stricter internal target gives the team time to respond before it misses an external commitment. Include the time window in the objective.

**Example** — A complete objective could read, “Over a rolling 30 days, at least 99.9% of eligible checkouts should finish correctly within two seconds.”

## Class 10 Balancing reliability and innovation

*4:53* · **Use the remaining error budget to decide whether to expand a rollout.**

Changes can introduce failures. An error budget makes that risk measurable. The allowed bad fraction equals 100% minus the SLO. Teams agree in advance when to continue releases, slow a rollout or prioritize repairs.

**Example** — With a 99.9% SLO and 100,000 eligible requests, the allowance is 100 bad requests. If 70 fail, 30 remain. A new release causing 10 failures per hour could consume that margin in three hours if the allowance stays fixed.

## One checkout example, four different numbers

Suppose 9,970 of 10,000 eligible attempts complete correctly within two seconds. Use the same window and eligibility rules throughout.

| Term | Question | Result |
| --- | --- | --- |
| Service level indicator (SLI) | What happened? | 9,970 ÷ 10,000 = **99.7%** |
| Service level objective (SLO) | What was the internal goal? | **99.9%** or at most 10 bad attempts |
| Service level agreement (SLA) | What did the example contract require? | **99.5%** or at most 50 bad attempts |
| Error budget | How much of the SLO allowance remains? | 30 bad attempts used three times the allowance. The team is **20 over budget**. |

The team missed its objective while meeting this example agreement. A time-based objective measures minutes instead. Converting failed requests to downtime would require more information.

## Check your understanding

A 30-day window contains 200,000 eligible attempts. The SLO is 99.95%. There are 80 bad attempts. How many more can fail at this fixed volume?

<details>
<summary>Show answer</summary>

The allowance is 200,000 × 0.0005 = **100**. That leaves **20**. The measured success rate is 99.96%. In a rolling window, recompute as requests enter and leave.

</details>

[Previous](01-Foundations.md) · [Course index](README.md) · [Next](03-SRE-principles.md)
