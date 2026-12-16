# Cloud fundamentals

[All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](97-106-Account-and-CLI.md)

**Learning goal** — Explain what changes when a workload moves from a data center to cloud services.

Classes 89–96 · AWS in progress · [Course index](../../Course/README.md)

## Topics

| Class and topic | Time | What you’ll learn |
| --- | --- | --- |
| [89 · AWS section introduction](#class-89-aws-section-introduction) | 2 min | Follow a single website from static files to a database-backed service. |
| [90 · Cloud computing](#class-90-cloud-computing) | 7 min | Understand how on-demand resources change capacity planning. |
| [91 · Deployment models](#class-91-deployment-models) | 5 min | Choose between public, private and hybrid deployments. |
| [92 · Traditional data centers](#class-92-traditional-data-centers) | 5 min | Identify the physical work behind a running server. |
| [93 · Service models](#class-93-service-models) | 6 min | Compare who manages the operating system, runtime and application. |
| [94 · Core cloud concepts](#class-94-core-cloud-concepts) | 6 min | Distinguish elasticity, scalability, availability and recovery. |
| [95 · Benefits and trade-offs](#class-95-benefits-and-trade-offs) | 7 min | Balance faster provisioning against ongoing costs. |
| [96 · Comparing providers](#class-96-comparing-providers) | 3 min | Compare equivalent services for the same workload. |

## Class 89 AWS section introduction

*2 min* · [Back to topics](#topics)

**Overview** — Follow one application from a static page to a service with a database and multiple copies of the app. At each step, identify what changed and which failure the new component addresses.

**Example** — A book cover can live in object storage. Saving a reader’s rating requires an API and durable storage. Restarting the API should leave the rating intact.

**Practice** — Draw a browser, a web server and a database. Mark where the user’s data should survive a restart.

## Class 90 Cloud computing

*7 min* · [Back to topics](#topics)

**Overview** — A cloud provider lets you request resources such as computing power and storage when needed. You choose capacity and configuration while the provider operates the underlying facilities. Usage and time can both affect the bill.

**Example** — A test server used for two hours can be released after the test. A retained disk still occupies storage even when the server is gone.

**Practice** — Compare renting a VM for a short test with purchasing a physical server. What keeps costing money after the test?

## Class 91 Deployment models

*5 min* · [Back to topics](#topics)

**Overview** — A public cloud offers provider-operated infrastructure to many customers. A private cloud serves one organization. A hybrid design connects separate environments so workloads or data can move between them.

**Example** — A cloud storefront that queries an on-site inventory database depends on the link between them. If the link fails, cached product pages may still load while stock checks fail.

**Practice** — A company keeps its existing database on site and runs the web layer in AWS. Identify the network dependency between the two.

## Class 92 Traditional data centers

*5 min* · [Back to topics](#topics)

**Overview** — Owning hardware involves purchasing, installation, power, cooling, spare parts and replacement. Planning for peak traffic can leave unused machines during normal periods. Cloud capacity still requires quota and availability planning.

**Example** — For a failed drive, the provider replaces the hardware. The application owner still checks whether a recent backup exists and tests that the restored data is usable.

**Practice** — List the tasks involved in replacing a failed disk locally. Which tasks remain when you use managed storage?

## Class 93 Service models

*6 min* · [Back to topics](#topics)

**Overview** — Infrastructure as a Service gives you a machine to manage. A platform service manages more of the runtime. Software as a Service provides a finished application. Responsibility for identities and access still matters in each model.

**Example** — For EpicBooks on EC2, the team patches the guest OS and deploys the code. With hosted email, the vendor runs the application while the team manages mailbox access.

| Model | Example | Who patches the operating system? | What you manage |
| --- | --- | --- | --- |
| IaaS | EC2 virtual machine | Your team patches the guest OS | OS, runtime, application and data |
| PaaS | Managed application runtime | Provider for the managed platform | Code, dependencies, settings and data |
| SaaS | Hosted email | Vendor | Accounts, sharing and retention settings |

**Practice** — Compare patching a web server on EC2 with using a hosted collaboration tool. Who maintains the operating system?

## Class 94 Core cloud concepts

*6 min* · [Back to topics](#topics)

**Overview** — Scalability is the ability to handle growth. Elasticity adjusts capacity as demand changes. High availability reduces interruptions, while disaster recovery restores service after a serious loss.

**Example** — Adding workers can shorten a queue. Placing them in two zones helps work continue through a zone outage. Restoring yesterday’s data handles a different risk.

| Scenario | Concept | What to measure |
| --- | --- | --- |
| Serve twice as many readers | Scalability | Requests per second at acceptable latency |
| Remove surplus servers after a sale | Elasticity | Time to adjust capacity |
| Stay online during an outage | High availability | Successful requests during the outage |
| Restore a corrupted database | Disaster recovery | Downtime and data lost |

**Practice** — A site adds workers during a sale and removes them overnight. That shows elasticity. A second zone addresses a different risk.

## Class 95 Benefits and trade-offs

*7 min* · [Back to topics](#topics)

**Overview** — Self-service shortens provisioning time and makes repeatable experiments easier. Metered resources can also turn forgotten disks, gateways and idle environments into ongoing costs.

**Example** — A one-day demo can leave a gateway running for weeks. Give every component an owner and record whether to retain it or remove it after the demo.

**Practice** — For each lab resource, record an owner, purpose and cleanup time. Include resources that survive a VM shutdown.

## Class 96 Comparing providers

*3 min* · [Back to topics](#topics)

**Overview** — Compare AWS, Azure and Google Cloud by the capability you need. Similar service names do not guarantee identical access rules, quotas, regions or costs.

**Example** — For a fair comparison, fix the Region requirements, CPU, memory, disk performance, runtime and monthly outbound traffic before comparing estimates.

| Capability | AWS | Azure | Google Cloud |
| --- | --- | --- | --- |
| Virtual server | EC2 | Azure Virtual Machines | Compute Engine |
| Object storage | S3 | Blob Storage | Cloud Storage |
| Managed MySQL | RDS for MySQL | Azure Database for MySQL | Cloud SQL for MySQL |

**Practice** — Compare EC2, Azure Virtual Machines and Compute Engine on one workload. Include disks and outbound traffic in the comparison.

## Check your understanding

A lab VM is idle. Can it still cost money?

<details>
<summary>Show answer</summary>

Yes. Compute, storage, IP addresses and other provisioned resources may incur separate charges. Check the bill and inventory.

</details>

## AWS references

[EC2 concepts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts.html)

[All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](97-106-Account-and-CLI.md)
