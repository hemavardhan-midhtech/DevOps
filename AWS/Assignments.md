# AWS practice assignments

[Class index](README.md) · Assignments 20–26

Use the instructions in Udemy for the exact requirements. These suggested checks help document the outcome. No lab completion is implied.

| Assignment | Practice goal | Evidence to collect |
| --- | --- | --- |
| 20 · After 101 | Account setup, budget and alerts | Record the plan, expiration and notification thresholds privately. Confirm the intended recipient. |
| 21 · After 118 | [Host a portfolio using S3](classes/113-119-Storage.md#class-118-static-website-lab) | Show the homepage, a working asset and the response to a missing path. Explain the hosting and HTTPS arrangement. |
| 22 · After 132 | Run the mini finance site on EC2 | Show the local HTTP response and the browser result using sample data. Identify the web server and build directory. |
| 23 · After 137 | Connect EpicBook on Ubuntu to MySQL RDS | Draw the private database path. Show a sample record surviving an application restart. |
| 24 · After 150 | Highly available two-tier app | Show the VPC, load balancer, Auto Scaling group and database design. Record healthy targets by zone and how you would confirm recovery. |
| 25 · After 152 | Book Review three-tier capstone | Trace a submission through the UI and API. Verify one stored review after a reload. |
| 26 · Final review | AI-assisted cost and security audit | Use sanitized resource descriptions. Verify each suggestion against AWS guidance and record what still needs review. |

## Lab record

For each exercise, record the objective, architecture sketch, expected result, observed result, one troubleshooting lesson and cleanup status. Label any untested recovery step as proposed.

## Cost and privacy checks

Before provisioning, verify [Free Tier eligibility](https://aws.amazon.com/free/) and estimated costs. [Budget alerts](https://docs.aws.amazon.com/cost-management/latest/userguide/budgets-managing-costs.html) can lag behind usage. Check ongoing charges for NAT gateways, load balancers, databases, public IPv4 addresses, volumes and snapshots.

After the exercise, inventory only your own lab resources and follow the lab cleanup plan. Preserve required data before removing resources. Confirm which items still incur charges. Keep payment details, account IDs, passwords, key files, tokens and real customer data out of public evidence.
