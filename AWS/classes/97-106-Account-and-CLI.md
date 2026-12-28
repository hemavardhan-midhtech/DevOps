# Account, billing and CLI

[Previous](89-96-Foundations.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](107-112-Regions-and-IAM.md)

**Learning goal** — Identify the active account and profile before you provision anything.

Guide 97–106 · Udemy 100–109 · Lessons completed · [Course index](../../Course/README.md)

## Topics

| Class and topic | Time | What you’ll learn |
| --- | --- | --- |
| [97 · AWS accounts](#class-97-aws-accounts) | 4 min | Tell the AWS account, signed-in identity and Region apart. |
| [98 · Account setup](#class-98-account-setup) | 5 min | Check lab access, recovery ownership and billing before setup. |
| [99 · Free Tier and costs](#class-99-free-tier-and-costs) | 4 min | Check eligibility and track costs before a lab starts. |
| [100 · Account protection](#class-100-account-protection) | 6 min | Separate root access from everyday work. |
| [101 · MFA and passwords](#class-101-mfa-and-passwords) | 5 min | Identify which sign-in system enforces MFA and password rules. |
| [102 · Ways to interact with AWS](#class-102-ways-to-interact-with-aws) | 8 min | Choose the console, CLI or SDK for the job. |
| [103 · Management Console](#class-103-management-console) | 9 min | Find a resource that seems to have disappeared. |
| [104 · Install the AWS CLI](#class-104-install-the-aws-cli) | 3 min | Check which AWS CLI installation the shell actually runs. |
| [105 · Use the AWS CLI](#class-105-use-the-aws-cli) | 4 min | Read an AWS command and verify the caller. |
| [106 · VS Code and the CLI](#class-106-vs-code-and-the-cli) | 4 min | Resolve profile differences between VS Code and a terminal. |

## Class 97 AWS accounts

*4 min* · Udemy 100 · [Back to topics](#topics)

**Overview** — An account separates resources, permissions and charges. One account can contain resources in several Regions. Switching Region does not switch accounts.

**Example** — Two roles can see different resources in the same account. The same role can also see different EC2 instances after a Region change.

| Identifier | What it selects | Common mistake |
| --- | --- | --- |
| AWS account ID | A 12-digit account identifier | Treating it as a password |
| Account alias | A friendly name for the IAM sign-in URL | Confusing it with a user name |
| Role or user ARN | A specific identity or session | Assuming all people in an account have the same access |
| Region | Geographic service location | Looking for an EC2 instance in the wrong Region |
| CLI profile | Local settings and credential source | Assuming a profile name proves the active account |

**Practice** — Before a lab, distinguish the signed-in identity, account and selected Region. Keep identifiers out of screenshots shared publicly.

## Class 98 Account setup

*5 min* · Udemy 101 · [Back to topics](#topics)

**Overview** — Account setup involves identity verification, contact details and a choice of plan. If an approved lab account already exists, confirm its permitted use and recovery arrangements before creating another.

**Example** — For a company sandbox, identify who owns account recovery and where costs appear. Use the approved sign-in page and keep personal payment details out of the lab.

**Before the first lab** — Check who owns the account, who can recover it, how to sign in and who receives cost notifications. For an individual account, keep the root email and recovery method accessible and protected. For an organization, follow the team’s access process.

**Practice** — Write down the approved lab environment and where to review billing. Never put verification codes or payment information in notes.

## Class 99 Free Tier and costs

*4 min* · Udemy 102 · [Back to topics](#topics)

**Overview** — Eligibility depends on the account, offer, service and limits. Check remaining credits, dates and usage in Billing. An AWS Budgets notification can arrive after charges accrue and does not by itself cap spending.

**Example** — A compute allowance may leave storage or network usage billable. Estimate each line separately, check the account’s current offer and plan a cleanup time.

| Term | Meaning |
| --- | --- |
| Free usage allowance | A service-specific quantity subject to eligibility and time limits |
| Credits | A balance applied to qualifying costs until used or expired |
| Free account plan | A restricted exploration plan with a time and credit limit |
| Paid account plan | Eligible credits and allowances can apply, with charges possible beyond them |
| Budget alert | A notification based on actual or forecast spending |

Check [AWS account plans](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/free-tier-plans.html) for the terms that apply to your account. Older accounts can have different eligibility rules.

**Practice** — Compare the intended service with the current offer. Include storage, public IPv4 addresses and network processing in the estimate.

## Class 100 Account protection

*6 min* · Udemy 103 · [Back to topics](#topics)

**Overview** — Protect the root account and reserve it for tasks that require it. Prefer temporary credentials for daily access. Give each workload only the permissions it needs.

**Example** — A report writer needs permission to upload reports. Assign that task to a workload role and protect root access with MFA for exceptional account tasks.

**Separate access paths** — Keep root credentials protected with MFA and avoid creating root access keys. Use a temporary workforce session for daily tasks and a separate role for each workload. A leaked application credential should have only the permissions that application needed.

**Practice** — Explain why an application that reads one bucket should have a scoped role instead of a shared administrator key.

## Class 101 MFA and passwords

*5 min* · Udemy 104 · [Back to topics](#topics)

**Overview** — Multi-factor authentication adds a separate proof of identity. An IAM account password policy applies to IAM user console passwords. Federated identities follow the identity provider’s rules.

**Example** — If work sign-in redirects to an organization’s identity provider, look there for enrollment and recovery instructions. Changing an IAM user policy would affect a different login path.

| Concept | Purpose | Example |
| --- | --- | --- |
| Identification | State who you are | Enter an IAM user name |
| Authentication | Verify the claim | Password and an authenticator code |
| Authorization | Decide which operation may proceed | Permit report reads |
| Password policy | Set rules for IAM user console passwords | Minimum length or reuse limits |

Two passwords still represent the same factor type. A password and a separate hardware security key combine knowledge and possession. See [class 108](107-112-Regions-and-IAM.md#class-108-identity-and-access-management) for a complete request.

**Practice** — Identify where MFA is managed for your sign-in method. Keep recovery details and MFA setup images private.

## Class 102 Ways to interact with AWS

*8 min* · Udemy 105 · [Back to topics](#topics)

**Overview** — The AWS Management Console supports visual exploration. The CLI makes a sequence reproducible. SDKs let programs call AWS APIs. All depend on the effective identity, permissions and service endpoint.

**Example** — Inspect a bucket visually in the console, list inventory from a repeatable CLI script and let an application upload reports through an SDK.

| Interface | Best fit | Example |
| --- | --- | --- |
| Console | Visual inspection | Inspect the state of a VM |
| Command Line Interface (CLI) | Repeatable shell commands | List instances in a chosen Region |
| Software Development Kit (SDK) | Application code | Upload a report from a program |
| Application Programming Interface (API) | Service operation behind the tools | EC2 DescribeInstances |

**Practice** — Choose a console for one visual check, a CLI command for a repeatable inventory and an SDK for application logic.

## Class 103 Management Console

*9 min* · Udemy 106 · [Back to topics](#topics)

**Overview** — Use the service search, verify the account and Region, then inspect the resource list and active filters. A resource can appear missing when you are viewing a different Region.

**Example** — If yesterday’s EC2 instance list looks empty, check the account, role, Region and filters before launching a duplicate server.

**Troubleshooting order** — Check the active account and role, selected Region, service and filters. An empty filtered list differs from an explicit access error. For an error, record the failed action and resource without sharing private identifiers.

**Practice** — Record the resource type and Region before troubleshooting. Remove filters before concluding that a resource disappeared.

## Class 104 Install the AWS CLI

*3 min* · Udemy 107 · [Back to topics](#topics)

**Overview** — Use the official AWS CLI v2 installer for the operating system where the command will run. Windows and Ubuntu under WSL can have different binaries and profiles.

**Example** — In Ubuntu under WSL, the executable path tells you whether the shell found a Linux installation or a Windows executable. Check the version in that same shell.

| Environment | Locate the executable | Check its version |
| --- | --- | --- |
| Windows PowerShell | `Get-Command aws` | `aws --version` |
| Ubuntu or WSL Bash | `command -v aws` | `aws --version` |

Check for an `aws-cli/2` version when using CLI v2. A successful version check works offline and establishes only that the executable runs.

**Practice** — In the intended shell, run `command -v aws` and `aws --version`. The version check does not require cloud credentials.

## Class 105 Use the AWS CLI

*4 min* · Udemy 108 · [Back to topics](#topics)

**Overview** — Commands combine a service, an operation and optional parameters. A named profile selects credentials and settings. Use a read-only operation to confirm context before making any change.

**Example** — In `aws sts get-caller-identity --profile lab`, STS is the service and the operation returns the caller. Compare the account and ARN with the intended lab identity.

**Read-only checks in Bash** — Replace `lab` with a configured profile. Stop at the first unexpected result.

| Command | Expected result | If it fails |
| --- | --- | --- |
| `command -v aws` | Executable path | Check installation and PATH in this shell |
| `aws --version` | CLI version | Check which binary the shell selected |
| `aws configure list-profiles` | Profile names | Check the current user and home directory |
| `aws sts get-caller-identity --profile lab` | Intended account and caller ARN | Check the sign-in session and profile |

**Reading a CLI command** — In an authorized lab with an existing profile, this query lists EC2 instance states in Mumbai. It requires EC2 DescribeInstances access.

```bash
aws ec2 describe-instances --profile lab --region ap-south-1 \
  --query 'Reservations[].Instances[].State.Name' --output table
```

`ec2` selects the service. `describe-instances` selects the operation. The profile chooses local configuration, the Region selects the service location, and the query and output options shape the displayed result. A caller identity check can succeed even when this query is denied.

**Practice** — Try `aws sts get-caller-identity --profile lab` only with an authorized configured profile. Inspect the result locally and do not publish it.

## Class 106 VS Code and the CLI

*4 min* · Udemy 109 · [Back to topics](#topics)

**Overview** — The integrated terminal inherits the environment of the selected shell. A Windows VS Code session and a WSL workspace can resolve different configuration files. A terminal and an extension may select different profiles.

**Example** — If a profile works in Ubuntu but is missing in VS Code, check the lower-left workspace indicator and the terminal shell. Compare the home directories and available profiles.

**Compare local and WSL sessions** — Run the same profile check in both terminals. Bash typically reads configuration under `~/.aws/` and Windows under `%UserProfile%\.aws\`. Environment variables can change file locations or configuration. Inspect only the settings needed for diagnosis and keep credentials private.

If an existing IAM Identity Center profile has expired, use the approved sign-in flow for that profile, such as `aws sso login --profile lab`. Confirm the caller again before making a change.

**Practice** — Compare `aws --version` and `aws configure list-profiles` in both terminals. Resolve differences before running a deployment.

## Check your understanding

Does a successful CLI version check confirm account access?

<details>
<summary>Show answer</summary>

It verifies the executable. Verify an authorized profile and its caller identity separately.

</details>

## AWS references

[Free Tier](https://aws.amazon.com/free/) · [AWS Budgets](https://docs.aws.amazon.com/cost-management/latest/userguide/budgets-managing-costs.html) · [IAM best practices](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html) · [CLI single sign-on](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-sso.html)

[Previous](89-96-Foundations.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](107-112-Regions-and-IAM.md)
