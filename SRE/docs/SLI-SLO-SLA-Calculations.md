# Reliability calculations

[Practice index](README.md#practice-guides) · [Classes 4–10](02-Measuring-reliability.md)

**Start with the user action.** In this exercise one eligible checkout is one valid purchase attempt. Count a retry with the same order ID once. A good attempt creates exactly one order and confirms it within two seconds. Include timeouts even when the server writes no response log. Reconcile client attempts with order records.

## 1. Did we meet the objective?

In 30 days there were 100,000 attempts. Of these, 40 timed out, 20 returned errors and 10 succeeded late. These groups do not overlap.

| Measure | Calculation | Meaning |
| --- | --- | --- |
| Bad events | 40 + 20 + 10 = 70 | Count each failed attempt once |
| Service level indicator (SLI) | 99,930 ÷ 100,000 × 100 = **99.93%** | Observed success |
| Service level objective (SLO) | 99.9% over 30 days | Internal target |
| Error budget | 100,000 × (1 − 0.999) = 100 | Maximum bad events |
| Budget consumed | 70 ÷ 100 = **70%** | 30 bad events remain at this volume |
| Service level agreement (SLA) | Example commitment of 99.5% | Met if it uses these same rules |

**Decision.** Another 40 failures at fixed volume would put the SLI at 99.89%. That misses the objective but still clears the example commitment. Check the agreement’s measurement window, exclusions and remedies separately.

## 2. How much downtime is allowed?

For a time-based objective multiply the measured time by the allowed bad fraction. A 30-day month has 43,200 minutes.

| Target | Allowed downtime in 30 days |
| --- | ---: |
| 99% | 7 h 12 min |
| 99.9% | 43 min 12 s |
| 99.95% | 21 min 36 s |
| 99.99% | 4 min 19.2 s |
| 99.999% | 25.92 s |

A one-minute outage at peak traffic can affect more purchases than ten minutes overnight. Keep a request budget in requests and a time budget in time.

## 3. How fast are we using the budget?

**Burn rate = observed bad fraction ÷ allowed bad fraction.** A 99.9% objective permits 0.1% bad events. If 50 of 10,000 recent attempts fail, the rate is 0.5% ÷ 0.1% = **5×**. At constant traffic and this sustained rate, a fresh 30-day allowance would last about six days. A short spike alone cannot predict the month.

## Try it before opening the answers

1. Of 200,000 attempts, 80 failed. At 99.95%, what remains?
2. A service was down for 25 minutes in 30 days. Did it meet 99.95% time availability?
3. The dashboard shows zero eligible requests. Can you report 100%?
4. A lab reports six healthy checks in one run. Is that a monthly SLI?

<details>
<summary>Answers and reasoning</summary>

1. The allowance is 100. **20 remain** and the SLI is 99.96%.
2. **No.** The allowance is 21 min 36 s, exceeded by 3 min 24 s.
3. **Undefined.** Investigate whether demand or telemetry disappeared.
4. **No.** The checks measure different conditions at one moment. Define eligible observations and collect them across the window.

</details>
