# IAM and application access

[Classes 107–112](classes/107-112-Regions-and-IAM.md) · [Users, groups and roles](classes/107-112-Regions-and-IAM.md#class-109-users-groups-and-roles) · [Policy examples](classes/107-112-Regions-and-IAM.md#writer-policy)

AWS Identity and Access Management controls which identities can perform actions on resources. A role has a trust policy that describes who can assume it. Permissions policies describe what an assumed role can do.

## Example for the monitoring lab

If a future EC2 version uploads reports to S3, attach an instance profile with a role for that workload. Limit uploads to a dedicated reports prefix. A local configuration backup does not require AWS credentials.

1. Identify the active account and role locally with `aws sts get-caller-identity`.
2. Compare the attempted action and exact resource with the role permissions and bucket policy.
3. Check applicable explicit denies and any encryption key requirements before changing access.

Keep credentials, reports and account identifiers out of public examples.
