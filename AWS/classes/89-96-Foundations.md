# Cloud fundamentals

[AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](97-106-Account-and-CLI.md)

**Learning goal** — Explain what changes when a workload moves from a data center to cloud services.

Classes 89–96 · AWS in progress · [Course index](../../Course/README.md)

## Class 89 AWS section introduction

*2 min* · **Follow one application from a static page to a service with a database and multiple copies of the app.**

At each step, identify what changed and which failure the new component addresses.

**Practice** — Draw a browser, a web server and a database. Mark where the user’s data should survive a restart.

## Class 90 Cloud computing

*7 min* · **A cloud provider lets you request resources such as computing power and storage when needed.**

You choose capacity and configuration while the provider operates the underlying facilities. Usage and time can both affect the bill.

**Practice** — Compare renting a VM for a short test with purchasing a physical server. What keeps costing money after the test?

## Class 91 Deployment models

*5 min* · **A public cloud offers provider-operated infrastructure to many customers.**

A private cloud serves one organization. A hybrid design connects separate environments so workloads or data can move between them.

**Practice** — A company keeps its existing database on site and runs the web layer in AWS. Identify the network dependency between the two.

## Class 92 Traditional data centers

*5 min* · **Owning hardware involves purchasing, installation, power, cooling, spare parts and replacement.**

Planning for peak traffic can leave unused machines during normal periods. Cloud capacity still requires quota and availability planning.

**Practice** — List the tasks involved in replacing a failed disk locally. Which tasks remain when you use managed storage?

## Class 93 Service models

*6 min* · **Infrastructure as a Service gives you a machine to manage.**

A platform service manages more of the runtime. Software as a Service provides a finished application. Responsibility for identities and access still matters in each model.

**Practice** — Compare patching a web server on EC2 with using a hosted collaboration tool. Who maintains the operating system?

## Class 94 Core cloud concepts

*6 min* · **Scalability is the ability to handle growth.**

Elasticity adjusts capacity as demand changes. High availability reduces interruptions, while disaster recovery restores service after a serious loss.

**Practice** — A site adds workers during a sale and removes them overnight. That shows elasticity. A second zone addresses a different risk.

## Class 95 Benefits and trade-offs

*7 min* · **Self-service shortens provisioning time and makes repeatable experiments easier.**

Metered resources can also turn forgotten disks, gateways and idle environments into ongoing costs.

**Practice** — For each lab resource, record an owner, purpose and cleanup time. Include resources that survive a VM shutdown.

## Class 96 Comparing providers

*3 min* · **Compare AWS, Azure and Google Cloud by the capability you need.**

Similar service names do not guarantee identical access rules, quotas, regions or costs.

**Practice** — Compare EC2, Azure Virtual Machines and Compute Engine on one workload. Include disks and outbound traffic in the comparison.

## Check your understanding

A lab VM is idle. Can it still cost money?

<details>
<summary>Show answer</summary>

Yes. Compute, storage, IP addresses and other provisioned resources may incur separate charges. Check the bill and inventory.

</details>

## AWS references

[EC2 concepts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts.html)

[AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](97-106-Account-and-CLI.md)
