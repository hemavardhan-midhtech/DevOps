# Regions and IAM

[Previous](97-106-Account-and-CLI.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](113-119-Storage.md)

**Learning goal** — Separate resource location from permission to access it.

Classes 107–112 · Completed December 16, 2026 · AWS in progress · [Course index](../../Course/README.md)

**Quick revision** · [Policy types](#policy-types-by-purpose) · [Managed and inline policies](#managed-and-inline-identity-policies) · [Policy JSON](#writer-policy) · [Decision flow](#how-aws-reaches-a-decision)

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

**Overview** — Choose a Region for your workload, then choose how to spread its components across Availability Zones (AZs). The Region answers **where your application runs**. The zone layout helps determine **what survives a local outage**.

| Term | Meaning | Example |
| --- | --- | --- |
| Region | Separate geographic area containing multiple AZs | Asia Pacific (Mumbai), `ap-south-1` |
| Availability Zone | One or more data centers with independent infrastructure within a Region | Two different zones in Mumbai |
| Virtual private cloud (VPC) | A regional virtual network | One address range for the application |
| Subnet | A range of addresses in exactly one AZ | One application subnet in each zone |
| Edge location | A nearby point that can deliver cached content through CloudFront | Serve a cached image closer to its reader |

**How to choose a Region** — Check data residency requirements, distance to users, service availability and costs. Check the recovery plan separately. Two AZs can reduce exposure to a zone outage. A regional outage requires a separate recovery strategy.

```mermaid
flowchart TD
    U["Readers"] --> LB["Regional load balancer"]
    subgraph V["One VPC in the Mumbai Region"]
        subgraph A["Zone A"]
            AppA["App in subnet A"]
        end
        subgraph B["Zone B"]
            AppB["App in subnet B"]
        end
    end
    LB --> AppA
    LB --> AppB
    AppA --> Data["Shared database endpoint"]
    AppB --> Data
```

**Example** — Each app instance can handle 60 requests per second. At 90 requests per second, losing either zone leaves a shortfall of 30. Also check whether the shared database can fail over. The drawing alone gives no guarantee about database availability.

**Practice** — An EC2 instance disappears from the console after you switch from Mumbai to another Region. Which setting would you check before launching another one?

<details>
<summary>Show answer</summary>

Return to the original Region and verify the account and filters. EC2 instances are regional. IAM users and roles are account identities shared across Regions in the same AWS partition. Policies can still restrict the Regions where actions are allowed.

</details>

## Class 108 Identity and Access Management

*7 min* · [Back to topics](#topics)

**Overview** — AWS Identity and Access Management (IAM) helps control **who can do what, on which resource, under which conditions**. Consider a teammate who needs to open a server-health report.

| Stage | Question | Example |
| --- | --- | --- |
| Identification | Who do you claim to be? | You enter your account alias and IAM username. |
| Authentication | How do you prove that claim? | AWS verifies your password and a second factor such as a security key. |
| Authorization | Is this exact request permitted? | AWS evaluates whether your session may read the requested S3 object. |
| Auditing | What happened afterward? | A configured CloudTrail S3 data event records the object request and its outcome. |

**Identity** is the user or role. A **principal** is the party making a request, such as an IAM user, an assumed-role session or an AWS service. **Credentials** provide evidence of identity. A **policy** contains rules that AWS evaluates for the request.

```mermaid
flowchart TD
    I["Enter account and user name"] --> A{"Credentials verified?"}
    A -->|No| F["Sign-in fails"]
    A -->|Yes| S["Signed-in session requests a report"]
    S --> P{"Request authorized?"}
    P -->|Yes| R["Read the report"]
    P -->|No| D["Access denied for this request"]
```

**Example** — A teammate signs in with multi-factor authentication (MFA), reads a report and then receives AccessDenied when deleting it. The sign-in succeeded. Reading and deleting are separate actions. MFA can satisfy a policy condition, but a successful MFA challenge by itself grants no delete permission.

**Practice** — Break “the monitor uploads today’s report” into four pieces.

<details>
<summary>Show answer</summary>

- **Who** — The monitor’s EC2 role session.
- **Action** — `s3:PutObject`.
- **Resource** — The object key `reports/today.txt` in the example bucket.
- **Condition** — The request must use HTTPS if the policy requires secure transport.

</details>

## Class 109 Users, groups and roles

*9 min* · [Back to topics](#topics)

**Overview** — An IAM user identifies one account identity. An IAM user group distributes permissions to its member users. A role provides a set of permissions that a trusted caller can assume temporarily.

| Concept | How access works | Typical use |
| --- | --- | --- |
| Account root user | Account owner identity with extensive authority | Tasks that require root access |
| IAM user | Can have a console password, access keys, both or neither | A specific account identity in an IAM lab |
| IAM user group | Members receive the permissions of attached policies | Apply read access to several IAM users |
| IAM role | An authorized caller assumes the role and receives expiring credentials | EC2 workload or temporary cross-account work |
| Federated workforce identity | A person signs in through an identity provider and gets an AWS role session | Employee access through IAM Identity Center |

**Membership rules** — One IAM user can join several IAM groups. A group cannot contain other groups or roles. A group has no password, cannot sign in and cannot serve as a principal in a bucket policy. A role has no permanent password or access keys of its own.

```mermaid
flowchart TD
    A["Lab user A"] --> G["ReportReaders group"]
    B["Lab user B"] --> G
    G --> Read["Group policy allows GetObject"]
    VM["EC2 monitor"] --> Role["ReportWriter role"]
    Role --> Write["Role policy allows PutObject"]
    Read --> S["Reports in S3"]
    Write --> S
```

**Example** — The readers can open known reports. The monitor can upload them. Neither job requires deleting reports. This is **least privilege**. In a real workplace, prefer federation for people and temporary role credentials for workloads.

**Practice** — A contractor needs two hours of access to inspect reports. Which arrangement avoids sharing the monitor’s credentials?

<details>
<summary>Show answer</summary>

Use an approved temporary read-only role session through the organization’s sign-in system. Scope the role to the needed reports and apply the session duration allowed by the organization. The monitor keeps its separate writer role.

</details>

## Class 110 IAM user and group exercise

*8 min* · [Back to topics](#topics)

**Overview** — Compare the same request before and after a user joins a group. Keep the identity, object and action fixed so you can see what changed.

**Lab walkthrough** — Use a policy simulator or an approved sandbox. The names below are fictional. This exercise needs no public bucket or long-lived access key.

1. Choose a test IAM user named `lab-reader` with no other grants for these reports.
2. Define a group named `ReportReaders` and attach the reader policy below to the group.
3. Evaluate the three requests in the table before adding the user.
4. Add the user to the group, allow time for changes to propagate and repeat the checks.
5. Remove the membership, compare again and clean up any disposable lab identities and policies you created.

**Reader policy** — This example allows a reader to fetch a known key under `reports/`.

```json
{
  "Version": "2012-10-17",
  "Statement": [{
    "Sid": "ReadHealthReports",
    "Effect": "Allow",
    "Action": "s3:GetObject",
    "Resource": "arn:aws:s3:::example-health-lab/reports/*"
  }]
}
```

| Simulated request | Before joining | While a member | After removal |
| --- | --- | --- | --- |
| Read `reports/today.txt` | Denied | Allowed | Denied |
| Read `private/payroll.txt` | Denied | Denied | Denied |
| Delete `reports/today.txt` | Denied | Denied | Denied |

**Example** — These are expected results for this isolated policy. A user might still read a report after removal if a separate policy grants access. Conversely, an explicit deny can block a group grant. A simulator is a learning aid and may differ from a live request.

**Practice** — Why might opening a known report work while browsing the bucket fails?

<details>
<summary>Show answer</summary>

The reader policy includes GetObject for matching objects. Browsing keys requires ListBucket on the bucket itself. The S3 console can also request other operations. Inspect the failed action before adding any permission.

</details>

## Class 111 Sign-in and role creation

*5 min* · [Back to topics](#topics)

**Overview** — A person signs in using the method their organization provides. Applications on EC2 can use a role without a person signing in on the server.

| Sign-in path | What you supply | Where permissions come from |
| --- | --- | --- |
| IAM user console | Account ID or alias, user name, password and MFA when required | User and group policies plus other applicable controls |
| Workforce portal | Organization sign-in and a choice of account and assigned access | An assigned permission set provisioned through an AWS role |
| EC2 application | The SDK obtains temporary credentials for the attached role | The instance role and applicable resource controls |

### Two policies for one role

1. **Trust policy** — Which principal can assume this role? For the EC2 monitor, choose the EC2 service as the trusted entity.
2. **Permissions policy** — What can the resulting session do? Attach the [writer policy in class 112](#writer-policy) to permit uploads only to the report prefix.

**Example trust policy for EC2**

```json
{
  "Version": "2012-10-17",
  "Statement": [{
    "Effect": "Allow",
    "Principal": { "Service": "ec2.amazonaws.com" },
    "Action": "sts:AssumeRole"
  }]
}
```

**Creation sequence** — In a sandbox, select IAM → Roles → Create role → AWS service → EC2. Review the trust relationship, attach the scoped permissions policy, name the role `ReportWriter` and review it. An **instance profile** carries the role to EC2. The console normally creates that profile for the EC2 use case. The administrator assigning the role needs appropriate permissions, including `iam:PassRole`.

```mermaid
sequenceDiagram
    participant EC as EC2
    participant STS as AWS STS
    participant App as Monitor SDK
    participant S3 as Amazon S3
    EC->>STS: Assume trusted role
    STS-->>EC: Issue temporary credentials
    App->>EC: Request role credentials through instance metadata
    EC-->>App: Return expiring credentials
    App->>S3: Sign and send report upload
    S3-->>App: Return result after authorization
```

**AWS Security Token Service (STS)** issues temporary credentials consisting of an access key ID, secret access key and session token, with an expiration time. Supported SDKs can refresh instance role credentials automatically. Keep these values out of scripts, logs and Git.

**Example** — The role trusts EC2. A developer who created that role cannot assume it personally just because they created it. A cross-account human role typically needs both trust in the target account and permission to call `sts:AssumeRole` in the source account.

**Practice** — If the monitor has a role session but S3 rejects the upload, where should you look?

<details>
<summary>Show answer</summary>

Check the active identity locally with `aws sts get-caller-identity` in the workload environment. Check whether credentials from another source override the intended role. Then compare PutObject, the exact object ARN, the bucket policy, applicable restrictions and any encryption key requirements.

</details>

## Class 112 IAM policies

*10 min* · [Back to topics](#topics)

**Overview** — A policy is a set of statements AWS evaluates for a request. First ask **where the policy applies**. Then ask **who manages it and whether it can be reused**. These are separate ways of classifying policies.

### Policy types by purpose

| Type | Where it applies | Question it answers |
| --- | --- | --- |
| Identity-based policy | IAM user, group or role | What may this identity do? |
| Resource-based policy | A resource such as an S3 bucket | Which principals may access this resource? |
| Role trust policy | The role itself, as a resource-based policy | Who can assume the role? |
| Permissions boundary | An IAM user or role | What is the most its identity policies can grant? |
| Session policy | A temporary session | How should the session’s permissions be narrowed? |

A boundary or session policy can limit access. Neither creates an allow by itself. For example, a role that only has read access cannot gain write access from a boundary that allows both.

<details>
<summary>Additional controls you may encounter in larger AWS environments</summary>

| Control | Main purpose |
| --- | --- |
| Service control policy (SCP) | Limits permissions of affected principals in AWS Organizations member accounts. |
| Resource control policy (RCP) | Limits permissions on supported resources in affected member accounts. |
| VPC endpoint policy | Restricts which requests can travel through that endpoint. |
| Access control list (ACL) | A service-specific grant mechanism, such as older S3 cross-account access settings. |
| AWS Resource Access Manager (RAM) share | Shares supported resources across accounts or organizational units. |
| Scope-down policy | Narrows permissions when deriving scoped credentials from existing temporary credentials. |

SCPs and RCPs set limits. A separate grant is still necessary. These are supplemental AWS reference concepts.

</details>

### Managed and inline identity policies

| Form | Who edits it? | Reuse | Example decision |
| --- | --- | --- | --- |
| AWS managed | AWS | Attach to multiple identities | Review a predefined policy and its scope before selecting it. |
| Customer managed | Your account’s authorized administrators | Attach to multiple identities in the account | Maintain one report-reader policy for multiple teams. |
| Inline | An authorized administrator edits it on one identity | Embedded in that identity | Tie an exceptional rule to one role’s lifecycle. |

A customer managed policy can be **identity-based** and **reusable** at the same time. Editing a shared policy can change access for every identity using it. Deleting an identity also deletes its inline policies.

### Writer policy

**Example** — Attach this identity policy to the example EC2 role from class 111. The names are illustrative. Review the actual bucket name and application requirements before using any policy in a lab.

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "WriteReportsOverHTTPS",
      "Effect": "Allow",
      "Action": "s3:PutObject",
      "Resource": "arn:aws:s3:::example-health-lab/reports/*",
      "Condition": {
        "Bool": { "aws:SecureTransport": "true" }
      }
    }
  ]
}
```

| Element | How to read it |
| --- | --- |
| Version | Policy language version. The date is independent of when you wrote the policy. |
| Statement | One rule or a collection of rules. |
| Sid | Optional statement identifier that helps a reviewer locate a rule. |
| Effect | Allow or Deny when the statement matches. |
| Principal | Who is covered in a resource or trust policy. In this identity policy, attachment to the role supplies that context. |
| Action | The service and operation, here uploading an object. |
| Resource | Amazon Resource Name (ARN) identifying the target. The wildcard covers keys under `reports/`. |
| Condition | The rule applies only if the request satisfies the test, here secure transport. |

**Important detail** — A conditional allow fails to grant access when its condition is false. Another applicable allow could still grant access. An explicit deny blocks a matching request even when another policy allows it.

### Bucket and object permissions

| Request | Action | Example ARN |
| --- | --- | --- |
| List keys | `s3:ListBucket` | `arn:aws:s3:::example-health-lab` |
| Open a report | `s3:GetObject` | `arn:aws:s3:::example-health-lab/reports/today.txt` |
| Save a report | `s3:PutObject` | `arn:aws:s3:::example-health-lab/reports/today.txt` |
| Delete a report | `s3:DeleteObject` | `arn:aws:s3:::example-health-lab/reports/today.txt` |

An upload can replace the current contents of an existing key. Use distinct report keys and consider versioning if preserving history matters.

### How AWS reaches a decision

This simplified example assumes a same-account request based on an identity policy, with no separate resource-based grant. Direct grants to certain principals and cross-account access have additional evaluation rules.

```mermaid
flowchart TD
    Q["Match action, resource and conditions"] --> D{"Applicable explicit deny?"}
    D -->|Yes| Deny["Explicit deny"]
    D -->|No| A{"Matching identity allow?"}
    A -->|No| I["Implicit deny"]
    A -->|Yes| L{"Within all applicable limits?"}
    L -->|No| I
    L -->|Yes| Y["Allowed in this example"]
```

**Practice** — Predict each request with only the writer policy above. Assume no other restrictions unless specified.

<details>
<summary>Show decisions and reasons</summary>

| Request | Result | Reason |
| --- | --- | --- |
| Upload `reports/today.txt` over HTTPS | Allow | Action, resource and condition match. |
| Read the same file | Implicit deny | No GetObject grant. |
| Upload `archive/today.txt` over HTTPS | Implicit deny | The key is outside the allowed prefix. |
| Upload the report over plain HTTP | Implicit deny | The secure transport condition fails. |
| Upload over HTTPS with a matching bucket policy deny | Explicit deny | The deny overrides the identity allow. |

</details>

## Check your understanding

A monitor uploads a file, a teammate reads it and neither can delete it. Explain the design without using the word “admin.”

<details>
<summary>Show answer</summary>

The EC2 service assumes the writer role through its trust policy. The role allows PutObject under the report prefix. The teammate receives GetObject through the reader group in the lab. Neither identity has a DeleteObject grant in this example. No explicit deny is needed for a missing grant to produce an implicit deny.

</details>

## AWS references

These study notes follow the numbered course outline. The monitor scenario, simulations and additional policy types are independent examples. The scenarios describe expected behavior, not a live AWS deployment.

- [Regions and Availability Zones](https://docs.aws.amazon.com/global-infrastructure/latest/regions/aws-regions-availability-zones.html) · [IAM best practices](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html)
- [IAM groups](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_groups.html) · [EC2 roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_switch-role-ec2.html)
- [Policy types](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html) · [Managed and inline policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_managed-vs-inline.html)
- [Policy elements](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements.html) · [Evaluation rules](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html) · [Cross-account rules](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic-cross-account.html) · [Policy simulator](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_testing-policies.html)

[Previous](97-106-Account-and-CLI.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](113-119-Storage.md)
