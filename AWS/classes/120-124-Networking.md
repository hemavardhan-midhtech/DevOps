# VPC networking

[Previous](113-119-Storage.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](125-132-Compute.md)

**Learning goal** — Trace a request across subnets and access controls.

Classes 120–121 completed · [Next class · 122](#class-122-routes-internet-gateways-and-nat) · [Course index](../../Course/README.md)

## Topics

| Class and topic | Time | What you’ll learn |
| --- | --- | --- |
| [120 · Networking overview](#class-120-networking-overview) | 1 min | Separate DNS, connection and HTTP problems. |
| [121 · Virtual Private Cloud](#class-121-virtual-private-cloud) | 4 min | Divide a VPC address range into distinct subnets. |
| [122 · Routes, internet gateways and NAT](#class-122-routes-internet-gateways-and-nat) | 8 min | Trace public ingress and private outbound IPv4 traffic. |
| [123 · Design public and private subnets](#class-123-design-public-and-private-subnets) | 10 min | Place the public entry point, app and database in appropriate subnets. |
| [124 · Security groups and network ACLs](#class-124-security-groups-and-network-acls) | 6 min | Compare stateful interface rules with stateless subnet rules. |

## Class 120 Networking overview

*1 min* · [Back to topics](#topics)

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

*4 min* · [Back to topics](#topics)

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

*8 min* · [Back to topics](#topics)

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

**Practice** — Trace an outbound update request. A NAT gateway can incur hourly and processing charges. Decide whether the lab needs one before provisioning.

## Class 123 Design public and private subnets

*10 min* · [Back to topics](#topics)

**Overview** — Separate the public entry point from application and database resources. Route table associations determine the actual path. A subnet name alone has no routing effect.

**Example** — A private database can receive traffic from the app over the VPC local route. The database needs no direct internet route for that connection.

**Practice** — Draw two Availability Zones. Place an internet-facing load balancer across public subnets and the database in private subnets. Mark which routes permit outbound access.

## Class 124 Security groups and network ACLs

*6 min* · [Back to topics](#topics)

**Overview** — Security groups are stateful and attach to network interfaces. Network ACLs are stateless subnet controls with ordered allow and deny rules. For ACLs, check both directions of a connection.

**Example** — A security group permits reply traffic for an allowed connection. A custom network ACL also needs a matching return path to the client’s temporary port.

| Property | Security group | Network ACL |
| --- | --- | --- |
| Scope | Network interface | Subnet boundary |
| Rules | Combined allow rules | First matching numbered allow or deny |
| Replies | Automatically allowed for tracked connections | Evaluate the reverse direction separately |

**Practice** — Map web traffic from the load balancer to the app and database traffic from the app to the database. Avoid exposing the database directly to the internet.

## Check your understanding

Does naming a subnet public give a VM internet access?

<details>
<summary>Show answer</summary>

Check the route to an internet gateway, instance addressing and traffic controls. Names alone do not set connectivity.

</details>

## AWS references

[VPC concepts](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html) · [Subnet sizing](https://docs.aws.amazon.com/vpc/latest/userguide/subnet-sizing.html) · [VPC security](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Security.html)

[Previous](113-119-Storage.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](125-132-Compute.md)
