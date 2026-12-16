# Regions and IAM

[Previous](97-106-Account-and-CLI.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](113-119-Storage.md)

**Learning goal** — Separate resource location from permission to access it.

Classes 107–112 · AWS in progress · [Course index](../../Course/README.md)

## Topics

| Class and topic | Time | What you’ll learn |
| --- | --- | --- |
| [107 · Regions and Availability Zones](#class-107-regions-and-availability-zones) | 14 min | Place resources across independent failure zones. |
| [108 · Identity and Access Management](#class-108-identity-and-access-management) | 7 min | Separate proof of identity from permission to perform an action. |
| [109 · Users, groups and roles](#class-109-users-groups-and-roles) | 9 min | Choose an identity for a person or running application. |
| [110 · IAM user and group exercise](#class-110-iam-user-and-group-exercise) | 8 min | Trace how membership changes effective permissions. |
| [111 · Sign-in and role creation](#class-111-sign-in-and-role-creation) | 5 min | Distinguish assuming a role from using its permissions. |
| [112 · IAM policies](#class-112-iam-policies) | 10 min | Match each IAM action with the right resource. |

## Class 107 Regions and Availability Zones

*14 min* · [Back to topics](#topics)

**Overview** — A Region is a geographic deployment area. An Availability Zone is an isolated location within it. A VPC spans a Region, while each subnet belongs to one zone. A second instance in the same zone still shares that zone’s risks.

**Example** — With one instance per zone, losing a zone leaves only half the initial capacity. Test whether the remaining instance can carry the peak workload.

**Practice** — Sketch two zones with one application instance per zone. Trace what remains available if either zone becomes unavailable.

## Class 108 Identity and Access Management

*7 min* · [Back to topics](#topics)

**Overview** — IAM determines who can request an action against a resource under specified conditions. Authentication establishes identity. Authorization determines whether the request is allowed.

**Example** — A successful login identifies a developer. An upload request still needs authorization for the selected bucket and key.

**Practice** — For a report upload, identify the workload, the write operation and the permitted destination prefix.

## Class 109 Users, groups and roles

*9 min* · [Back to topics](#topics)

**Overview** — An IAM user represents an identity in an account. A group collects IAM users for permissions management. A role provides temporary credentials when assumed by a trusted identity or service.

**Example** — A group can organize IAM users who maintain reports. An EC2 workload can assume its own role and receive temporary credentials without a stored access key.

| IAM concept | Can it sign in directly? | Example |
| --- | --- | --- |
| User | With appropriate credentials | An individual IAM identity |
| Group | No | A set of IAM users with shared permissions |
| Role | An authorized principal assumes it | EC2 app obtains temporary permissions |

**Practice** — Use a workload role for an EC2 app. Explain why adding an IAM user to a group is different from assuming a role.

## Class 110 IAM user and group exercise

*8 min* · [Back to topics](#topics)

**Overview** — The exercise illustrates how a group conveys permissions to its members. For workforce access, prefer federation where available. Avoid creating unused credentials just to follow an older demonstration.

**Lab walkthrough** — In an approved sandbox, create a group for report readers, attach the lab’s scoped read policy and add the test IAM user. Compare the user’s effective permissions before and after membership. Remove temporary lab identities when finished.

**Example** — Removing a user from a read group removes that grant. Another group or a direct policy might still grant the same action, so check every relevant source.

**Practice** — Compare a group’s allowed actions with a member’s direct permissions. Check what each policy actually grants.

## Class 111 Sign-in and role creation

*5 min* · [Back to topics](#topics)

**Overview** — A role’s trust policy specifies who can assume it. Its permissions policies govern what the resulting session can do. A valid login alone does not grant role access.

**Example** — If role assumption succeeds and the upload fails, inspect the resulting session’s permissions for the upload and the bucket’s access rules.

**Practice** — If role assumption fails, inspect trust and caller authorization. If a later service call fails, evaluate the role session and resource policy.

## Class 112 IAM policies

*10 min* · [Back to topics](#topics)

**Overview** — Read the effect, actions, resources and conditions in each statement. Start with narrow permissions. An applicable explicit deny overrides an allow, and other controls can limit the effective result.

**Example** — Listing a bucket can reveal a filename while opening that file still fails. Listing and reading require distinct actions and resource types.

| Task | IAM action | Example resource |
| --- | --- | --- |
| List keys | `s3:ListBucket` | `arn:aws:s3:::demo-books` |
| Read a cover | `s3:GetObject` | `arn:aws:s3:::demo-books/covers/42.jpg` |
| Upload a cover | `s3:PutObject` | `arn:aws:s3:::demo-books/covers/42.jpg` |

These rows identify the action and resource for each task. Other controls, including encryption key permissions, can affect the request.

**Practice** — Distinguish listing a bucket from reading an object. The first operation targets the bucket and the second targets an object key.

## Check your understanding

A role is assumed successfully but a read fails. What next?

<details>
<summary>Show answer</summary>

Inspect the resulting permissions, resource policy and applicable restrictions for the exact action and object.

</details>

## AWS references

[IAM best practices](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html) · [VPC security](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Security.html)

[Previous](97-106-Account-and-CLI.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](113-119-Storage.md)
