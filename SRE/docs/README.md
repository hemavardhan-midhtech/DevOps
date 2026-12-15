# SRE – The Big Picture

**Separate Udemy course · Anderson Carvalho · 7 sections · 36 classes · 2 h 10 min**

[Course on Udemy](https://www.udemy.com/course/sre-the-big-picture/) · [10-page revision PDF](SRE-The-Big-Picture-Notes.pdf) · [DevOps repository](../../README.md)

**Main learning.** Decide what a successful experience means for a user. Measure it, agree on an acceptable level of failure and use that evidence to guide releases and incident response.

## Study by section

| Section | Classes | What you can explain afterward |
| --- | --- | --- |
| [01 · Foundations](01-Foundations.md) | 01–03 | Explain why a working homepage can coexist with an unreliable service. |
| [02 · Measuring reliability](02-Measuring-reliability.md) | 04–10 | Define an indicator, choose an objective and use an error budget to evaluate a release. |
| [03 · SRE principles](03-SRE-principles.md) | 11–18 | Use the seven principles to decide how much risk to accept and which repetitive tasks to remove. |
| [04 · SRE practices](04-SRE-practices.md) | 19–26 | Move from detection to recovery, then turn incident evidence into a prevention plan. |
| [05 · The SRE role](05-The-SRE-role.md) | 27–29 | Describe how an SRE combines systems knowledge, programming and communication in daily work. |
| [06 · Adopting SRE](06-Adopting-SRE.md) | 30–33 | Plan a pilot, choose a team structure and explain how to evaluate adoption. |
| [07 · Review and next steps](07-Review-and-next-steps.md) | 34–36 | Explain the course in one scenario and identify different next steps for managers and engineers. |

## Practice guides

These independent exercises supplement the seven course sections.

| Guide | Practice goal |
| --- | --- |
| [Interview questions](SRE-Interview-Questions.md) | Rehearse 21 questions across all seven sections. |
| [SLI, SLO and SLA calculations](SLI-SLO-SLA-Calculations.md) | Work out error budgets, downtime and burn rate. |
| [Incident scenarios](SRE-Real-World-Scenarios.md) | Investigate six simulated service problems. |
| [Lab postmortem](Incident-Postmortem.md) | Separate evidence from hypotheses in the WSL project. |
| [Tools and responsibilities](SRE-Tools-and-Responsibilities.md) | Choose a tool and explain the limits of its output. |
| [SRE and DevOps](SRE-vs-DevOps.md) | Explain how teams collaborate on a release. |

**Hands-on connection** · [Test the disk warning with Git](../../Git/Server-Health-Mini-Project.md).

## Revision routes

- **Explain reliability to a manager.** Use the numerical example in section 2. Explain how a team can meet a customer agreement while missing its internal goal.
- **Prepare for an incident interview.** Read classes 20–22, then compare the evidence in the [server health report](../../Projects/server-health/docs/Automated_Server_Health_Monitoring_System.pdf) with the interview example in section 5.
- **Practice with code.** Try the offline exercise in section 7 and explain what its result says about the monitor.

## Class directory

Class numbers and running times follow the public course outline. The headings describe the topics in study language.

### 01 · Foundations

- [01 · The SRE journey](01-Foundations.md#class-01-the-sre-journey) (6:40)
- [02 · What SRE stands for](01-Foundations.md#class-02-what-sre-stands-for) (3:13)
- [03 · Where SRE began](01-Foundations.md#class-03-where-sre-began) (4:20)

### 02 · Measuring reliability

- [04 · Customer expectations](02-Measuring-reliability.md#class-04-customer-expectations) (4:41)
- [05 · Measuring reliability](02-Measuring-reliability.md#class-05-measuring-reliability) (4:28)
- [06 · The good, the bad and the ugly](02-Measuring-reliability.md#class-06-the-good-the-bad-and-the-ugly) (1:57)
- [07 · The highest reliability level](02-Measuring-reliability.md#class-07-the-highest-reliability-level) (4:54)
- [08 · The minimum reliability level](02-Measuring-reliability.md#class-08-the-minimum-reliability-level) (2:45)
- [09 · The desired reliability level](02-Measuring-reliability.md#class-09-the-desired-reliability-level) (4:52)
- [10 · Balancing reliability and innovation](02-Measuring-reliability.md#class-10-balancing-reliability-and-innovation) (4:53)

### 03 · SRE principles

- [11 · Seven guiding principles](03-SRE-principles.md#class-11-seven-guiding-principles) (1:39)
- [12 · Embracing risk](03-SRE-principles.md#class-12-embracing-risk) (2:00)
- [13 · Service level objectives](03-SRE-principles.md#class-13-service-level-objectives) (2:50)
- [14 · Eliminating toil](03-SRE-principles.md#class-14-eliminating-toil) (2:44)
- [15 · Monitoring as a principle](03-SRE-principles.md#class-15-monitoring-as-a-principle) (2:41)
- [16 · Automation](03-SRE-principles.md#class-16-automation) (2:03)
- [17 · Release engineering](03-SRE-principles.md#class-17-release-engineering) (2:10)
- [18 · Simplicity](03-SRE-principles.md#class-18-simplicity) (2:33)

### 04 · SRE practices

- [19 · Seven everyday practices](04-SRE-practices.md#class-19-seven-everyday-practices) (1:58)
- [20 · Monitoring in practice](04-SRE-practices.md#class-20-monitoring-in-practice) (1:57)
- [21 · Incident response](04-SRE-practices.md#class-21-incident-response) (4:10)
- [22 · Root cause analysis and postmortems](04-SRE-practices.md#class-22-root-cause-analysis-and-postmortems) (5:19)
- [23 · Testing and releasing](04-SRE-practices.md#class-23-testing-and-releasing) (6:08)
- [24 · Capacity planning](04-SRE-practices.md#class-24-capacity-planning) (4:50)
- [25 · Development](04-SRE-practices.md#class-25-development) (2:45)
- [26 · User experience](04-SRE-practices.md#class-26-user-experience) (2:19)

### 05 · The SRE role

- [27 · Defining the role](05-The-SRE-role.md#class-27-defining-the-role) (3:40)
- [28 · Daily responsibilities](05-The-SRE-role.md#class-28-daily-responsibilities) (4:04)
- [29 · Who can become an SRE?](05-The-SRE-role.md#class-29-who-can-become-an-sre) (4:58)

### 06 · Adopting SRE

- [30 · First steps](06-Adopting-SRE.md#class-30-first-steps) (4:25)
- [31 · Groundwork](06-Adopting-SRE.md#class-31-groundwork) (1:25)
- [32 · Team structures](06-Adopting-SRE.md#class-32-team-structures) (14:42)
- [33 · Adoption challenges](06-Adopting-SRE.md#class-33-adoption-challenges) (2:35)

### 07 · Review and next steps

- [34 · Course recap](07-Review-and-next-steps.md#class-34-course-recap) (1:22)
- [35 · Managers and senior leaders](07-Review-and-next-steps.md#class-35-managers-and-senior-leaders) (1:21)
- [36 · Software engineers and system administrators](07-Review-and-next-steps.md#class-36-software-engineers-and-system-administrators) (1:05)

## Sources and scope

These study notes combine the public Udemy outline and the saved revision PDF, which drew on transcript excerpts for classes 1, 10 and 32. The examples, lab connections and review questions are independent study aids. Class 36 directs learners to the course slides available in Udemy.
