# Amazon EC2 · Elastic Compute Cloud

[Compute classes](classes/125-132-Compute.md) · [SSH and Apache](classes/125-132-Compute.md#class-131-ssh-and-the-http-service) · [Networking](classes/120-124-Networking.md)

An EC2 instance is a virtual server. For the course web server, distinguish the path an administrator uses to reach Linux from the path a visitor uses to reach the application.

## EC2 Architecture

![Visitors reach the application through a load balancer. Administrators have a separate optional bastion path.](architecture-diagrams/vpc-subnets.svg)

| Path | Common port | What a successful connection establishes |
| --- | --- | --- |
| SSH | TCP 22 | An authorized user can open a shell. |
| HTTP | TCP 80 | An HTTP server answers. Check the response body too. |
| HTTPS | TCP 443 | The client can negotiate TLS and request the site. |

## Key components

- **AMI and instance type** determine the starting image and available compute. [Compare families](classes/125-132-Compute.md#class-129-instance-families-and-sizes).
- **Security groups** filter traffic on network interfaces. Network ACLs filter traffic at subnet boundaries.
- **Key pair** supports OS login. An instance role supports access to AWS services.
- **Elastic IP** is an allocated public IPv4 address that can be associated with a supported resource. Review charges while allocated.
- **Elastic Block Store (EBS)** provides persistent volumes. [Review volume retention and recovery](classes/113-119-Storage.md#class-119-elastic-block-store).

## EC2 Lifecycle

A new instance moves from pending to running. An EBS-backed instance can stop and start again. Termination permanently ends that instance. [Compare reboot, stop and termination](classes/125-132-Compute.md#class-127-ec2-fundamentals).

## AWS CLI commands

For an existing authorized profile, replace the example Region if needed. This read-only query displays instance IDs, types and states locally.

```bash
aws ec2 describe-instances --profile lab --region ap-south-1 \
  --query 'Reservations[].Instances[].[InstanceId,InstanceType,State.Name]' --output table
```

| Operation | Before using it |
| --- | --- |
| `run-instances` | Review AMI, type, network, storage, access and cost. |
| `stop-instances` | Verify the instance IDs and impact on users. |
| `start-instances` | Confirm addressing and application readiness after startup. |
| `terminate-instances` | Confirm the exact IDs, authorization, backups and volume deletion settings. |

## SSH Access

[Class 131](classes/125-132-Compute.md#class-131-ssh-and-the-http-service) covers the private key, AMI username, Apache installation, service status and HTTP tests.

## Interview questions

**Can EC2 pass status checks while a site is down?** Yes. Apache may have failed or the site may point to the wrong document root.

**Can a VM reach S3 using an SSH key?** AWS API access requires an authorized identity such as a role session. The OS key authenticates the SSH login.

## Hands-on lab

Use the [launch checklist](classes/125-132-Compute.md#class-130-first-instance-launch), connect through your approved access path and verify Apache locally and from the intended client. As an optional extension, compare with Nginx on a separate test instance or port. If creating a reusable AMI, remove sensitive data first and account for retained snapshots.
