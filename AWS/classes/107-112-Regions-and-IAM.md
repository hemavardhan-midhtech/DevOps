# Regions and IAM

[Previous](97-106-Account-and-CLI.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](113-119-Storage.md)

**Learning goal** — Separate resource location from permission to access it.

Classes 107–112 · AWS in progress · [Course index](../../Course/README.md)

## Class 107 Regions and Availability Zones

*14 min* · **A Region is a geographic deployment area.**

An Availability Zone is an isolated location within it. A VPC spans a Region, while each subnet belongs to one zone. A second instance in the same zone still shares that zone’s risks.

**Practice** — Sketch two zones with one application instance per zone. Trace what remains available if either zone becomes unavailable.

## Class 108 Identity and Access Management

*7 min* · **IAM determines who can request an action against a resource under specified conditions.**

Authentication establishes identity. Authorization determines whether the request is allowed.

**Practice** — For a report upload, identify the workload, the write operation and the permitted destination prefix.

## Class 109 Users, groups and roles

*9 min* · **An IAM user represents an identity in an account.**

A group collects IAM users for permissions management. A role provides temporary credentials when assumed by a trusted identity or service.

**Practice** — Use a workload role for an EC2 app. Explain why adding an IAM user to a group is different from assuming a role.

## Class 110 IAM user and group exercise

*8 min* · **The exercise illustrates how a group conveys permissions to its members.**

For workforce access, prefer federation where available. Avoid creating unused credentials just to follow an older demonstration.

**Practice** — Compare a group’s allowed actions with a member’s direct permissions. Check what each policy actually grants.

## Class 111 Sign-in and role creation

*5 min* · **A role’s trust policy specifies who can assume it.**

Its permissions policies govern what the resulting session can do. A valid login alone does not grant role access.

**Practice** — If role assumption fails, inspect trust and caller authorization. If a later service call fails, evaluate the role session and resource policy.

## Class 112 IAM policies

*10 min* · **Read the effect, actions, resources and conditions in each statement.**

Start with narrow permissions. An applicable explicit deny overrides an allow, and other controls can limit the effective result.

**Practice** — Distinguish listing a bucket from reading an object. The first operation targets the bucket and the second targets an object key.

## Check your understanding

A role is assumed successfully but a read fails. What next?

<details>
<summary>Show answer</summary>

Inspect the resulting permissions, resource policy and applicable restrictions for the exact action and object.

</details>

## AWS references

[IAM best practices](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html) · [VPC security](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Security.html)

[Previous](97-106-Account-and-CLI.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](113-119-Storage.md)
