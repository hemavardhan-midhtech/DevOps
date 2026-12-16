# 01 · Foundations

[Course index](README.md) · [Next](02-Measuring-reliability.md)

**Learning goal** — Explain why a working homepage can coexist with an unreliable service.

## Topics

| Class and topic | Time | Overview |
| --- | --- | --- |
| [01 · The SRE journey](#class-01-the-sre-journey) | 6:40 | Measure the task a customer came to finish. |
| [02 · What SRE stands for](#class-02-what-sre-stands-for) | 3:13 | Use engineering to make the next failure less likely or easier to recover from. |
| [03 · Where SRE began](#class-03-where-sre-began) | 4:20 | Build tools that let a small team operate a growing service. |

## Class 01 The SRE journey

*6:40* · [Back to topics](#topics)

**Overview** — Measure the task a customer came to finish. In the opening story, a company wins customers with a new idea. As demand grows, unreliable service gives competitors an opening. The company learns to keep serving customers during failures, even at busy times.

**Example** — A store can lose sales while its homepage is online. Follow a customer all the way through payment and order confirmation.

```mermaid
flowchart TD
    B["Browse products"] --> C["Submit order"]
    C --> P{"Payment confirmed?"}
    P -->|No| Fail["Record failed checkout"]
    P -->|Yes| O{"Order visible to customer?"}
    O -->|No| Review["Reconcile payment and order"]
    O -->|Yes| Good["Count successful checkout"]
```

**Practice** — Trace checkout from opening the cart to receiving an order number. Mark two failures that a homepage check would miss.

## Class 02 What SRE stands for

*3:13* · [Back to topics](#topics)

**Overview** — Use engineering to make the next failure less likely or easier to recover from. Site Reliability Engineering applies software engineering to running services. Site includes the systems behind an app. Reliability describes how consistently people can use it. Engineering means building lasting improvements into the system.

**Example** — If workers repeatedly stall, investigate why. Add a recovery mechanism and a test that reproduces the failure.

**Practice** — Pick one repeated manual recovery. Write a test that would demonstrate the underlying problem has been fixed.

## Class 03 Where SRE began

*4:20* · [Back to topics](#topics)

**Overview** — Build tools that let a small team operate a growing service. Google brought software engineers into production operations to solve a scaling problem. If each new service needs more manual care, the operations queue grows with traffic. Reusable software lets the same team handle more work.

**Example** — One deployment tool can check readiness for dozens of services. Each team can reuse the checks and improve them when it discovers a failure.

**Practice** — Compare the weekly effort of checking 5 hosts and 50 hosts at two minutes each. Identify the first step worth automating.

## Why the origin matters

In [Google’s first-hand account](https://sre.google/sre-book/introduction/), Ben Treynor Sloss describes taking responsibility for a seven-person production team in 2003. A useful question for a growing service is which manual step would double in cost if request volume doubled.

## Check your understanding

A store reports 100% homepage availability, but 40 of 1,000 checkout attempts time out. What should the team report?

<details>
<summary>Show answer</summary>

Assuming the rest succeeded, checkout success was **96%**. The homepage figure describes a different action. Check whether the failures affected a specific payment method or region.

</details>

[Course index](README.md) · [Next](02-Measuring-reliability.md)
