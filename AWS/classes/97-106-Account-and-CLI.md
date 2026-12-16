# Account, billing and CLI

[Previous](89-96-Foundations.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](107-112-Regions-and-IAM.md)

**Lessons 97–106** · Identify the active account and profile before you provision anything.

## 97 · AWS accounts

*4min* · An account separates resources, permissions and charges. One account can contain resources in several Regions. Switching Region does not switch accounts.

**Practice** — Before a lab, distinguish the signed-in identity, account and selected Region. Keep identifiers out of screenshots shared publicly.

## 98 · Account setup

*5min* · Account setup involves identity verification, contact details and a choice of plan. If an approved lab account already exists, confirm its permitted use and recovery arrangements before creating another.

**Practice** — Write down the approved lab environment and where to review billing. Never put verification codes or payment information in notes.

## 99 · Free Tier and costs

*4min* · Eligibility depends on the account, offer, service and limits. Check remaining credits, dates and usage in Billing. An AWS Budgets notification can arrive after charges accrue and does not by itself cap spending.

**Practice** — Compare the intended service with the current offer. Include storage, public IPv4 addresses and network processing in the estimate.

## 100 · Account protection

*6min* · Protect the root account and reserve it for tasks that require it. Prefer temporary credentials for daily access. Give each workload only the permissions it needs.

**Practice** — Explain why an application that reads one bucket should have a scoped role instead of a shared administrator key.

## 101 · MFA and passwords

*5min* · Multi-factor authentication adds a separate proof of identity. An IAM account password policy applies to IAM user console passwords. Federated identities follow the identity provider’s rules.

**Practice** — Identify where MFA is managed for your sign-in method. Keep recovery details and MFA setup images private.

## 102 · Ways to interact with AWS

*8min* · The console supports exploration. The CLI makes a sequence reproducible. SDKs let programs call AWS APIs. All depend on the effective identity, permissions and service endpoint.

**Practice** — Choose a console for one visual check, a CLI command for a repeatable inventory and an SDK for application logic.

## 103 · Management Console

*9min* · Use the service search, verify the account and Region, then inspect the resource list and active filters. A resource can appear missing when you are viewing a different Region.

**Practice** — Record the resource type and Region before troubleshooting. Remove filters before concluding that a resource disappeared.

## 104 · Install the AWS CLI

*3min* · Use the official AWS CLI v2 installer for the operating system where the command will run. Windows and Ubuntu under WSL can have different binaries and profiles.

**Practice** — In the intended shell, run `command -v aws` and `aws --version`. The version check does not require cloud credentials.

## 105 · Use the AWS CLI

*4min* · Commands combine a service, an operation and optional parameters. A named profile selects credentials and settings. Use a read-only operation to confirm context before making any change.

**Practice** — Try `aws sts get-caller-identity --profile lab` only with an authorized configured profile. Inspect the result locally and do not publish it.

## 106 · VS Code and the CLI

*4min* · The integrated terminal inherits the environment of the selected shell. A Windows VS Code session and a WSL workspace can resolve different configuration files. A terminal and an extension may select different profiles.

**Practice** — Compare `aws --version` and `aws configure list-profiles` in both terminals. Resolve differences before running a deployment.

## AWS references

[Free Tier](https://aws.amazon.com/free/) · [AWS Budgets](https://docs.aws.amazon.com/cost-management/latest/userguide/budgets-managing-costs.html) · [IAM best practices](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html) · [CLI single sign-on](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-sso.html)

[Previous](89-96-Foundations.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](107-112-Regions-and-IAM.md)
