# VPC networking

[Previous](113-119-Storage.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](125-132-Compute.md)

**Lessons 120–124** · Trace a request across subnets and access controls.

## 120 · Networking overview

*1min* · A request needs a destination, a route and an application listening on the expected port. DNS maps a name to an address. TCP and HTTP answer different questions about the connection.

**Practice** — For an application URL, label its host, protocol, port and path. Decide which observation would distinguish DNS failure from an HTTP error.

## 121 · Virtual Private Cloud

*4min* · A VPC is an isolated virtual network with an address range. Subnets divide the address space into zones and routing domains. Plan nonoverlapping ranges for networks that may later connect.

**Practice** — Inside `10.0.0.0/16`, sketch two distinct subnets such as `10.0.1.0/24` and `10.0.2.0/24`.

## 122 · Routes, internet gateways and NAT

*8min* · A route table chooses the next hop for a destination. A public subnet has a direct route to an internet gateway. For outbound IPv4 internet access, a private subnet can use a public NAT gateway in a public subnet.

**Practice** — Trace an outbound update request. A NAT gateway can incur hourly and processing charges. Decide whether the lab needs one before provisioning.

## 123 · Design public and private subnets

*10min* · Separate the public entry point from application and database resources. Route table associations determine the actual path. A subnet name alone has no routing effect.

**Practice** — Draw two Availability Zones. Place an internet-facing load balancer across public subnets and the database in private subnets. Mark which routes permit outbound access.

## 124 · Security groups and network ACLs

*6min* · Security groups are stateful and attach to network interfaces. Network ACLs are stateless subnet controls with ordered allow and deny rules. For ACLs, check both directions of a connection.

**Practice** — Map web traffic from the load balancer to the app and database traffic from the app to the database. Avoid exposing the database directly to the internet.

## AWS references

[VPC security](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Security.html)

[Previous](113-119-Storage.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](125-132-Compute.md)
