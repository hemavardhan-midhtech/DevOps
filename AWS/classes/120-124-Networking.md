# VPC networking

[Previous](113-119-Storage.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](125-132-Compute.md)

**Learning goal** — Trace a request across subnets and access controls.

Guide 120–124 · Udemy 123–127 · Lessons completed · [EC2 and React](125-132-Compute.md) · [Course index](../../Course/README.md)

## Topics

| Class and topic | Time | What you’ll learn |
| --- | --- | --- |
| [120 · Networking overview](#class-120-networking-overview) | 1 min | Separate DNS, connection and HTTP problems. |
| [121 · Virtual Private Cloud](#class-121-virtual-private-cloud) | 4 min | Divide a VPC address range into distinct subnets. |
| [122 · Routes, internet gateways and NAT](#class-122-routes-internet-gateways-and-nat) | 8 min | Trace public ingress and private outbound IPv4 traffic. |
| [123 · Design public and private subnets](#class-123-design-public-and-private-subnets) | 10 min | Place the public entry point, app and database in appropriate subnets. |
| [124 · Security groups and network ACLs](#class-124-security-groups-and-network-acls) | 6 min | Compare stateful interface rules with stateless subnet rules. |

## Class 120 Networking overview

*1 min* · Udemy 123 · [Back to topics](#topics)

**Overview** — A request needs a destination, a route and an application listening on the expected port. DNS maps a name to an address. TCP and HTTP answer different questions about the connection.

**Example** — For `https://books.example/reviews`, the browser resolves the host, connects on port 443 and negotiates TLS before requesting the path. A 404 means an HTTP server answered.

| Stage | What success establishes | If it fails |
| --- | --- | --- |
| DNS lookup | The hostname resolves to an address. | Verify the spelling and DNS record. |
| TCP connection | A listener accepts a connection on the destination port. | Check the route, traffic rules and listening process. |
| TLS handshake | The client establishes an encrypted session and validates the server certificate. | Check the certificate name, validity and trust chain. |
| HTTP request | A web server or intermediary responds. | Inspect the status, response body and request path. |

**S3 connection** — A 403 AccessDenied response means an HTTP endpoint answered. For a static website, verify the endpoint type, exact object key, index document and applicable access policies. With CloudFront, also check origin access control. A 403 alone cannot establish whether the key exists. [Review the S3 lab](113-119-Storage.md#class-118-static-website-lab).

**Practice** — For an application URL, label its host, protocol, port and path. Decide which observation would distinguish DNS failure from an HTTP error.

## Class 121 Virtual Private Cloud

*4 min* · Udemy 124 · [Back to topics](#topics)

**Overview** — A VPC is an isolated virtual network with an address range. Subnets divide the address space into zones and routing domains. Plan nonoverlapping ranges for networks that may later connect.

### Build an address plan

A **Virtual Private Cloud (VPC)** spans one Region. Each subnet belongs to one Availability Zone. An EC2 network interface receives a private address from its subnet. A route table chooses where traffic goes, while security rules decide which traffic may pass.

**CIDR** stands for Classless Inter-Domain Routing. In an IPv4 address, the number after the slash gives the count of fixed network bits. The remaining bits determine the size of the range.

| Scope | CIDR block | Address range | Total addresses |
| --- | --- | --- | ---: |
| Regional VPC | `10.0.0.0/16` | 10.0.0.0 through 10.0.255.255 | 65,536 |
| App subnet in zone A | `10.0.1.0/24` | 10.0.1.0 through 10.0.1.255 | 256 |
| App subnet in zone B | `10.0.2.0/24` | 10.0.2.0 through 10.0.2.255 | 256 |

A /24 leaves eight bits for addresses, giving 2⁸ = 256. For these ordinary AWS subnets, AWS reserves the first four and the last address. That leaves **251 assignable addresses per subnet** before any resources use them.

![A regional load balancer distributes traffic to applications in two separate subnets and Availability Zones.](../architecture-diagrams/mumbai-availability-zones.svg)

**Example** — Two /24 subnets inside a /16 can occupy different zones. Assigning overlapping ranges would make it impossible to tell which subnet owns a destination.

**Practice** — Inside `10.0.0.0/16`, sketch two distinct subnets such as `10.0.1.0/24` and `10.0.2.0/24`.

<details>
<summary>Can we also add 10.0.1.128/25 to this VPC alongside the two example subnets?</summary>

No. It spans 10.0.1.128 through 10.0.1.255, which is inside the first subnet. A free range such as 10.0.3.0/25 would fit. It has 128 addresses and 123 assignable addresses after reservations.

</details>

## Class 122 Routes, internet gateways and NAT

*8 min* · Udemy 125 · [Back to topics](#topics)

**Overview** — A route table chooses the next hop for a destination. A public subnet has a direct route to an internet gateway. For outbound IPv4 internet access, a private subnet can use a public NAT gateway in a public subnet.

**Example** — A private app fetching an update can send traffic through a public NAT gateway. Visitors reach the app through the public load balancer on a separate path.

```mermaid
flowchart TD
    App["Private EC2 instance"] --> RT{"Destination address?"}
    RT -->|Within this VPC| L["Local route"]
    L --> DB["Private database"]
    RT -->|Public IPv4 default route| N["Public NAT gateway"]
    N --> IG["Internet gateway"]
    IG --> U["Update server"]
```

| Example subnet | VPC route | IPv4 default route |
| --- | --- | --- |
| Public | `10.0.0.0/16` local | `0.0.0.0/0` to internet gateway |
| Private app | `10.0.0.0/16` local | `0.0.0.0/0` to NAT gateway |
| Isolated database | `10.0.0.0/16` local | None |

The most specific matching route wins. [Compare the incoming web request](../architecture-diagrams/Diagrams.md#1-public-and-private-subnets-in-a-vpc) · [AWS routing examples](https://docs.aws.amazon.com/vpc/latest/userguide/route-table-options.html)

### Follow the destination

| Component | Job | Common mistake |
| --- | --- | --- |
| Subnet association | Selects the subnet’s route table, using the VPC main table if there is no explicit association | Editing a table the subnet never uses |
| Internet gateway (IGW) | Connects the VPC to the internet | Assuming a route alone gives a VM a public IPv4 address |
| Public NAT gateway | Translates outbound connections for private resources and passes back replies | Expecting unsolicited inbound SSH through NAT |
| Default IPv4 route | Matches destinations without a more specific route | Sending internal database traffic through NAT unnecessarily |

**Worked example** — A VM at `10.0.11.25` connects to a database at `10.0.21.8`. Both the local /16 and default /0 match, so the longer /16 wins. A public package server outside the VPC follows the default route in this example. For a zonal public NAT gateway, check its Elastic IP and the public subnet’s route to the IGW.

**Practice** — Trace an outbound update request. A NAT gateway can incur hourly and processing charges. Decide whether the lab needs one before provisioning.

## Class 123 Design public and private subnets

*10 min* · Udemy 126 · [Back to topics](#topics)

**Overview** — Separate the public entry point from application and database resources. Route table associations determine the actual path. A subnet name alone has no routing effect.

**Example** — A private database can receive traffic from the app over the VPC local route. The database needs no direct internet route for that connection.

### Plan the network before creating it

Use one VPC with CIDR `10.0.0.0/16`. Each row represents two non-overlapping subnets, one in each Availability Zone.

| Tier | Zone A | Zone B | IPv4 default route |
| --- | --- | --- | --- |
| Public load balancer | `10.0.1.0/24` | `10.0.2.0/24` | Internet gateway |
| Private application | `10.0.11.0/24` | `10.0.12.0/24` | NAT if outbound internet is required |
| Isolated database | `10.0.21.0/24` | `10.0.22.0/24` | None |

![Public load balancer and optional administrator path lead to the private app tier, which connects to the database.](../architecture-diagrams/vpc-subnets.svg)

**Lab sequence** — In an approved sandbox, choose the Region and CIDR, create the VPC and subnets, attach the IGW, then associate the correct route table with each subnet. Inspect the effective routes before adding any billable NAT resources. With zonal NAT gateways, using a gateway in each app subnet’s own zone avoids a dependency on another zone for updates.

**Review** — A subnet named `private-app` has a direct IGW route. How should you classify it?

<details>
<summary>Show answer</summary>

It is a public subnet by routing. An individual VM still needs public addressing for direct IPv4 internet connectivity, traffic rules that permit the connection and a listening service.

</details>

**Practice** — Draw two Availability Zones. Place an internet-facing load balancer across public subnets and the database in private subnets. Mark which routes permit outbound access.

## Class 124 Security groups and network ACLs

*6 min* · Udemy 127 · [Back to topics](#topics)

**Overview** — Security groups are stateful and attach to network interfaces. Network ACLs are stateless subnet controls with ordered allow and deny rules. For ACLs, check both directions of a connection.

**Example** — A security group permits reply traffic for an allowed connection. A custom network ACL also needs a matching return path to the client’s temporary port.

| Property | Security group | Network ACL |
| --- | --- | --- |
| Scope | Network interface | Subnet boundary |
| Rules | Combined allow rules | First matching numbered allow or deny |
| Replies | Automatically allowed for tracked connections | Evaluate the reverse direction separately |

### Write the traffic rules from the request path

| Receiving service | Example inbound TCP port | Allowed source |
| --- | --- | --- |
| HTTPS listener | 443 | Intended client networks |
| Application | 8080 | Load balancer security group |
| MySQL database | 3306 | Application security group |

The sending side also needs outbound permissions. Referencing the application security group as the database source lets replacement app instances use the same rule when they receive that group.

**Troubleshooting example** — If the app connects from temporary port 51000 to database port 3306, the reply travels from 3306 back to 51000. Inspect both subnet ACLs in both directions. The client’s temporary port varies. An earlier matching deny in a numbered ACL wins over a later allow. Use VPC Flow Logs to look for rejected traffic, then compare the matching interfaces and rules.

**Practice** — Map web traffic from the load balancer to the app and database traffic from the app to the database. Avoid exposing the database directly to the internet.

## Check your understanding

Does naming a subnet public give a VM internet access?

<details>
<summary>Show answer</summary>

Check the route to an internet gateway, instance addressing and traffic controls. Names alone do not set connectivity.

</details>

## AWS references

[NAT gateways](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-nat-gateway.html) · [VPC traffic controls](https://docs.aws.amazon.com/vpc/latest/userguide/infrastructure-security.html)

[VPC concepts](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html) · [Subnet sizing](https://docs.aws.amazon.com/vpc/latest/userguide/subnet-sizing.html) · [VPC security](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Security.html)

[Previous](113-119-Storage.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](125-132-Compute.md)
