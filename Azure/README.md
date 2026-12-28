# Azure Cloud · Section 8

[Course directory](../Course/README.md) · [Daily log](../DAILY.md) · [Previous · AWS](../AWS/README.md) · [Next · Terraform](../Terraform/README.md)

**Lessons 156–166 completed.** Use the bookstore example to compare Azure services with AWS. The two account-creation entries share a course title. Their practice tasks are complementary study suggestions.

## Topics

| Lesson | Time | What you’ll learn |
| --- | --- | --- |
| [156 · Azure introduction](#class-156-azure-introduction) | 3 min | Follow a request across Azure services. |
| [157 · Live session replay](#class-157-live-session-replay) | 1 min | Use the replay to reconstruct one decision. |
| [158 · Azure account](#class-158-azure-account) | 21 min | Separate identity, billing and resource scope. |
| [159 · Create Azure account I](#class-159-create-azure-account-i) | 2 min | Check the environment before registration. |
| [160 · Create Azure account II](#class-160-create-azure-account-ii) | 2 min | Verify access and cost visibility after setup. |
| [161 · Azure global infrastructure](#class-161-azure-global-infrastructure) | 13 min | Distinguish a Region from an availability zone. |
| [162 · Azure architecture and resource management](#class-162-azure-architecture-and-resource-management) | 10 min | Choose where to group resources and assign access. |
| [163 · Azure compute](#class-163-azure-compute) | 34 min | Choose a runtime by operational responsibility. |
| [164 · Azure networking](#class-164-azure-networking) | 37 min | Trace inbound and outbound paths separately. |
| [165 · Azure storage](#class-165-azure-storage) | 18 min | Choose storage from the application’s access pattern. |
| [166 · Azure databases](#class-166-azure-databases) | 13 min | Use query patterns to select a database. |

## Class 156 Azure introduction

*3 min* · [Back to topics](#topics)

**Overview** — A bookstore needs a place to run its API, store book covers and persist reviews. Draw each responsibility before choosing a service. Decide what the customer must be able to do when one component fails.

**Example** — A cached book cover may load even if the reviews API is unavailable.

**Practice** — Name one check that proves the API can save and retrieve a review.

## Class 157 Live session replay

*1 min* · [Back to topics](#topics)

**Overview** — This is an optional replay entry. Use it to record the starting environment, the change made and the evidence of success. The following is a suggested exercise.

**Example** — If the instructor changes a resource setting, pause before the result and predict which request should behave differently.

**Practice** — Capture one reproducible observation without copying account details.

## Class 158 Azure account

*21 min* · [Back to topics](#topics)

**Overview** — Microsoft Entra ID authenticates people and applications. A tenant is a directory for identities. A subscription organizes resources for billing and access management. Azure role-based access control (RBAC) combines a principal, a role and a scope.

**Example** — A developer with Reader on one resource group can inspect its resources but that assignment alone gives no permission to create a VM.

**Practice** — Explain why a successful sign-in can still lead to an empty subscription list.

## Class 159 Create Azure account I

*2 min* · [Back to topics](#topics)

**Overview** — The course lists two entries with the same title. For this first study check, identify whether an existing approved subscription is available. Confirm the sign-in method, billing owner and current eligibility before creating an account.

**Example** — A work login and a personal Microsoft account can open different directories even when the display names look similar.

**Practice** — Identify the correct tenant and who can help with subscription access. Keep payment and verification details private.

## Class 160 Create Azure account II

*2 min* · [Back to topics](#topics)

**Overview** — For the second study check, select the intended directory and subscription in the portal. Review filters, permissions and cost visibility. Configure appropriate alerts if authorized. A budget alert alone does not stop spending.

**Example** — A missing project can be caused by a subscription filter. Check that filter before recreating resources.

**Practice** — Write a private checklist covering subscription, intended Region, spending alerts and cleanup owner.

## Class 161 Azure global infrastructure

*13 min* · [Back to topics](#topics)

**Overview** — A Region is a geographic deployment area. Zones within supported Regions provide separate failure domains. Check that the selected service and SKU support the intended zone configuration. Regional recovery requires a separate plan for data and traffic.

**Example** — Two web servers in different zones still depend on the same database. Trace database availability before claiming the whole service can survive an outage.

**Capacity check** — One remaining server can handle 80 of the 120 requests per second. Plan for the 40-request gap and the time needed to bring replacements online.

**Practice** — If each of two servers handles 80 requests per second, calculate the shortfall after losing one at a peak of 120.

## Class 162 Azure architecture and resource management

*10 min* · [Back to topics](#topics)

**Overview** — Azure Resource Manager processes resource management requests. Management groups organize subscriptions. Subscriptions contain resource groups, which hold resources. RBAC assignments can be inherited from parent scopes. Tags support reporting, while policies enforce configuration requirements.

**Example** — A sandbox resource group can contain a VM, its disk and a network interface. A shared production database belongs outside the disposable lab group.

| Scope | Bookstore example | Decision |
| --- | --- | --- |
| Management group | Training subscriptions | Which rules apply across subscriptions? |
| Subscription | Engineering sandbox | Where is usage billed? |
| Resource group | Bookstore lab | What shares a lifecycle? |
| Resource | Web VM | Who can restart this VM? |

**Practice** — List the resources that would be affected by deleting the lab group. Identify any shared dependencies before cleanup.

## Class 163 Azure compute

*34 min* · [Back to topics](#topics)

**Overview** — A VM offers control of the guest operating system. App Service hosts web applications on a managed platform. Functions runs event-driven code. Azure Kubernetes Service (AKS) provides managed Kubernetes orchestration while the team still owns its workloads.

**Example** — A legacy process needing custom OS packages fits a VM. A short task triggered by a new image can run as a function.

**Practice** — Select a runtime for a reviews API and name one responsibility your team would retain.

## Class 164 Azure networking

*37 min* · [Back to topics](#topics)

**Overview** — A virtual network (VNet) contains subnets. A network interface connects a VM to a subnet. Routes choose the next hop. Network security groups (NSGs) evaluate prioritized, stateful allow and deny rules. With NSGs on both a subnet and an interface, traffic must pass both.

**Example** — A public HTTPS entry point forwards requests to a private app. A database accepts connections from the app tier. The database needs no public listener for this path.

![Example Azure request paths](bookstore.svg)

**Read the diagram** — The browser can fetch a cover even if the database is unavailable. Treat page delivery and review submission as separate health checks.

**Practice** — If the home page loads but review submission times out, trace the API and database paths independently.

## Class 165 Azure storage

*18 min* · [Back to topics](#topics)

**Overview** — Blob Storage holds objects in containers inside a storage account. Azure Files provides shared file access. Managed disks provide block devices to VMs. Replication protects against selected failures. Recovery from deletion requires a separate retention plan.

**Example** — Place cover images in Blob Storage, a VM boot filesystem on a managed disk and shared files on a suitable file share.

**Practice** — Decide how quickly an archived report must be restored before choosing its access tier.

## Class 166 Azure databases

*13 min* · [Back to topics](#topics)

**Overview** — Relational engines enforce relationships and support transactions. Azure SQL Database, Azure Database for PostgreSQL and Azure Database for MySQL serve different engine requirements. Azure Cosmos DB supports distributed NoSQL workloads where partitioning and access patterns matter.

**Example** — A review row can reference a book ID through a foreign key. The cover image can stay in Blob Storage with its object key in the book record.

### Bridge from AWS

| Need | AWS example | Azure example |
| --- | --- | --- |
| Virtual machine | EC2 | Azure Virtual Machines |
| Network boundary | VPC | VNet |
| Object storage | S3 | Blob Storage |
| Managed PostgreSQL | RDS for PostgreSQL | Azure Database for PostgreSQL |
| Workload identity | IAM role for EC2 | Managed identity |

Compare permissions, recovery, networking and cost separately. These are functional comparisons, not interchangeable configurations.

**Practice** — Trace one saved review by ID. Separate a connection timeout from rejected credentials and a missing table.

## Check your understanding

The VM is running and book covers appear, but a review disappears after refresh. Which path needs investigation?

<details>
<summary>Show answer</summary>

Trace the API response and saved record ID, database connection and transaction result. A successful image download tests a separate path.

</details>

## References

These are original study notes based on the December 28 Udemy outline. The exercises are suggested practice. Lesson progress is tracked separately from lab evidence.

[Regions](https://learn.microsoft.com/en-us/azure/reliability/regions-overview) · [Resource Manager](https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/overview) · [Compute choices](https://learn.microsoft.com/en-us/azure/architecture/guide/technology-choices/compute-decision-tree) · [Virtual networks](https://learn.microsoft.com/en-us/azure/virtual-network/virtual-networks-overview) · [Storage](https://learn.microsoft.com/en-us/azure/storage/common/storage-introduction)
