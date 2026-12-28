# EC2 and React

[Previous](120-124-Networking.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](133-137-Databases.md)

**Learning goal** — Explain why a running VM can still serve a broken website.

Guide 125–132 · Udemy 128–135 · Lessons completed · [Course index](../../Course/README.md)

## Topics

| Class and topic | Time | What you’ll learn |
| --- | --- | --- |
| [125 · AWS compute choices](#class-125-aws-compute-choices) | 4 min | Match a workload to a VM, container or event handler. |
| [126 · Virtual machines](#class-126-virtual-machines) | 6 min | Read the resources visible inside a virtual machine. |
| [127 · EC2 fundamentals](#class-127-ec2-fundamentals) | 4 min | Plan for reboot, stop and termination. |
| [128 · EC2 components](#class-128-ec2-components) | 6 min | Identify which launch setting controls each part of a server. |
| [129 · Instance families and sizes](#class-129-instance-families-and-sizes) | 9 min | Choose an instance family using workload measurements. |
| [130 · First instance launch](#class-130-first-instance-launch) | 14 min | Check both EC2 health and application readiness. |
| [131 · SSH and the HTTP service](#class-131-ssh-and-the-http-service) | 8 min | Test web service health independently of remote login. |
| [132 · Run a React site on a VM](#class-132-run-a-react-site-on-a-vm) | 19 min | Deploy compiled React assets and diagnose a blank page. |

## Class 125 AWS compute choices

*4 min* · Udemy 128 · [Back to topics](#topics)

**Overview** — EC2 provides virtual machines. Containers package an application and its dependencies. Lambda runs code in response to events. Choose by runtime requirements, control, scaling and operational effort.

**Example** — A legacy server requiring custom OS packages fits a VM. A short thumbnail job triggered by an upload may fit Lambda. Containers suit a repeatable application environment.

| Option | What you deploy | What you operate | Example |
| --- | --- | --- | --- |
| EC2 | Machine image and application | Guest OS, packages, service and scaling | Apache web host |
| ECS on Fargate | Container image and task definition | Application, task resources and service settings | Containerized reviews API |
| Lambda | Function code or container image | Handler, event source, permissions and limits | Process an uploaded report |

**Key distinction** — Containers package software. ECS schedules tasks. Fargate provides the compute for those tasks without requiring your team to maintain EC2 hosts. A container can also run on a VM you manage.

**Practice** — Compare hosting a long-running web process with reacting to a new report upload. Decide who manages the operating system in each design.

## Class 126 Virtual machines

*6 min* · Udemy 129 · [Back to topics](#topics)

**Overview** — A virtual machine has its own guest operating system, virtual CPUs, memory, network interfaces and storage. Its resources come from an underlying host.

**Example** — A host laptop may have 16 GB of memory while a guest sees only 4 GB. Size the application using the limits it actually sees.

### Verify which machine you are measuring

A hypervisor shares physical hardware among virtual machines. Each VM runs its own guest kernel. Two Linux containers on one host typically share that host’s kernel.

| Question | Linux command | What the result tells you |
| --- | --- | --- |
| Which host am I inspecting? | `hostname` | Check the session before investigating an alert. |
| Which OS image booted? | `cat /etc/os-release` | Choose the correct package manager and service name. |
| How many processors can this process use? | `nproc` | Compare available CPUs with expected capacity. |
| What memory is available? | `free -h` | Read the available column alongside swap use. |
| Which disk backs the web files? | `findmnt -T /var/www/html` | Confirm the mount after Apache creates the directory. |

**Practice** — Compare `uname -sr`, `nproc` and `free -h` on the intended machine. Record which environment produced each reading.

## Class 127 EC2 fundamentals

*4 min* · Udemy 130 · [Back to topics](#topics)

**Overview** — An EC2 instance is a virtual server launched from an image. Stopping an EBS-backed instance can leave storage charges. Terminating it can delete volumes according to their settings.

**Example** — A reboot normally keeps the attached EBS volume. A stop and start can change an automatically assigned public IPv4 address. Termination follows each volume’s deletion setting.

| Operation | EBS-backed instance | Data and connectivity |
| --- | --- | --- |
| Reboot | Restarts the guest OS | RAM contents are lost. Addresses normally stay the same. |
| Stop and start | Returns to running, potentially on a new host | EBS persists. Instance-store data is lost. An auto-assigned public IPv4 address usually changes. |
| Terminate | Ends the instance permanently | Instance-store data is lost. EBS volumes follow their individual deletion settings. |

**Cost check** — Review retained disks, snapshots and allocated public IPv4 addresses separately. Verify the recovery method before terminating a lab instance with data you need.

**Practice** — Before changing state, identify durable data, attached storage and any address the application depends on.

## Class 128 EC2 components

*6 min* · Udemy 131 · [Back to topics](#topics)

**Overview** — An AMI supplies the starting image. Instance type sets capacity. Subnet, security groups and addresses control connectivity. A role provides application access to AWS. User data can automate initial setup.

**Example** — If a replacement boots the wrong software, compare its image ID and initialization logs. If it boots correctly but cannot read reports, check its instance role.

| Launch setting | Question to answer | Failure to investigate |
| --- | --- | --- |
| Amazon Machine Image (AMI) | Which OS, architecture and starting software? | Package manager or login user differs from expectations. |
| Instance type | Is the CPU architecture compatible and is capacity sufficient? | Launch fails or the workload saturates. |
| VPC, subnet and interface | Where does the instance get its address? | Wrong route or missing network path. |
| Security group | Which sources and ports are permitted? | SSH succeeds while HTTP times out. |
| Key pair | Which public key is installed for SSH? | Client cannot authenticate. Keep the private key local. |
| IAM instance profile | Which role can the application use? | S3 rejects a report upload. |
| EBS block device mapping | Which volumes attach and which survive termination? | A replacement lacks expected files. |
| User data | What should run at first boot? | Initialization fails while EC2 still reports running. |

**Remember** — The SSH key authenticates an OS login. The IAM role supplies temporary AWS API credentials. Neither substitutes for the other.

**Practice** — Write a launch checklist. Keep credentials out of user data. Decide which settings must be identical when replacing an instance.

## Class 129 Instance families and sizes

*9 min* · Udemy 132 · [Back to topics](#topics)

**Overview** — General-purpose, compute-optimized and memory-optimized families target different constraints. Select capacity from measurements. Burstable types also require attention to sustained CPU demand.

**Example** — A CPU-bound image conversion job may benefit from more compute. A process that spends most of its time waiting on database queries needs a different investigation.

### Read an instance type

In `m7i.large`, M identifies the general-purpose family, 7 is the generation, i indicates an Intel processor and large is the size within the family. Check actual specifications before comparing sizes across families.

| Workload signal | Candidate family | Evidence to collect |
| --- | --- | --- |
| Balanced web server | M | CPU, memory and request latency |
| Occasional short CPU spikes | T | CPU credit balance and sustained usage |
| CPU-heavy batch processing | C | Throughput per vCPU and queue duration |
| Large in-memory working set | R | Available memory, swap and out-of-memory events |

**SRE check** — If CPU is low while response time rises, compare storage latency, database response time and network waits before changing instance size. Measure memory inside the guest or with an agent that reports it.

**Practice** — Compare latency, CPU, memory and storage wait during a test. A larger CPU will not resolve every slow database call.

## Class 130 First instance launch

*14 min* · Udemy 133 · [Back to topics](#topics)

**Overview** — Review Region, image, type, networking, storage and cost together. Wait for status checks, then independently verify that the application is ready.

**Example** — An instance can pass system checks while its installation script is still running. Wait for the expected application response before treating it as ready.

```mermaid
flowchart TD
    A{"EC2 status checks pass?"} -->|No| B["Review instance and system status"]
    A -->|Yes| C{"Local HTTP response correct?"}
    C -->|No| D["Check startup logs and listening port"]
    C -->|Yes| E{"Public URL works?"}
    E -->|No| F["Check DNS, routing and load balancer"]
    E -->|Yes| G["Test the page and its assets"]
```

### Launch and verify an authorized lab VM

1. Confirm the account, Region and estimated cost. Tag the instance with its purpose and planned cleanup time.
2. Choose a trusted Linux AMI, compatible instance type and a login method. Select the matching key pair before launch if using SSH.
3. Confirm the subnet and access path. Restrict SSH to the approved source. Keep private instances on a managed or private access path.
4. Review EBS size, encryption and deletion settings. Attach a scoped IAM role only if the workload calls AWS APIs.
5. Inspect status checks and startup logs. Verify the application response, then record the result and review remaining resources.

| Check | What it tests | First investigation |
| --- | --- | --- |
| System | Underlying AWS infrastructure | Check AWS-reported host or networking problems. |
| Instance | Guest reachability | Inspect boot logs, memory pressure and OS networking. |
| Attached EBS, where supported | Reachability and I/O to attached volumes | Inspect volume status and storage errors. |
| Application | The user-visible result | Compare local and external responses with the expected page. |

**Practice** — Record the intended access method, expected service port and teardown plan. A running instance can still have an unavailable web server.

## Class 131 SSH and the HTTP service

*8 min* · Udemy 134 · [Back to topics](#topics)

**Overview** — Remote access depends on the image’s login user, the approved access path and correct credentials. The Apache service commonly uses `httpd` on Amazon Linux and `apache2` on Ubuntu.

**Apache setup for a lab VM** — Use the row for your operating system on an authorized test instance. These commands install Apache, start it and enable startup after reboot. Check that another server is not already using port 80.

| Operating system | Install | Start and enable |
| --- | --- | --- |
| Amazon Linux 2023 | `sudo dnf install httpd` | `sudo systemctl enable --now httpd` |
| Ubuntu | `sudo apt update && sudo apt install apache2` | `sudo systemctl enable --now apache2` |

**Example** — An SSH session proves that the management path works. A local web request checks the HTTP process. An external request also exercises routing and the public endpoint.

### Connect from Ubuntu or WSL

Use the correct username for the AMI and your own approved lab hostname. The following Bash example assumes a private key stored under your Linux home directory. Replace the example host first. Verify the host key fingerprint through a trusted source on first connection.

```bash
key="$HOME/.ssh/lab.pem"
chmod 400 "$key"
ssh -i "$key" ec2-user@host.example
```

Amazon Linux commonly uses `ec2-user`. Ubuntu commonly uses `ubuntu`. Keep the private key off GitHub. If a private subnet has no direct internet route, use your approved private connection or configured Session Manager access.

### Verify Apache after installation

On the lab VM, set the service name to `apache2` for Ubuntu or `httpd` for Amazon Linux.

```bash
service=httpd
systemctl is-active "$service"
systemctl is-enabled "$service"
ss -lnt 'sport = :80'
curl -sS -i --max-time 5 http://127.0.0.1/
journalctl -u "$service" -n 20 --no-pager
```

| Observation | What to investigate |
| --- | --- |
| SSH times out | Destination, route, approved source, TCP 22 and subnet ACLs |
| SSH reports permission denied | AMI login user, private key and its file permissions |
| Local HTTP connection refused | Apache startup logs and port binding |
| Local page works but external request times out | Interface binding, traffic rules, routes and the intended public entry point |
| HTTP 200 shows the wrong site | Host header, virtual host and document root |

**Review** — What does an active but disabled service mean?

<details>
<summary>Show answer</summary>

The service is running now. Its unit is not enabled for automatic startup through its normal boot target. Check both the current state and startup configuration when a site disappears after reboot.

</details>

**Practice** — On your authorized lab host, check `systemctl is-active httpd` or its Ubuntu equivalent. Compare `curl -I http://127.0.0.1/` with the intended site URL.

## Class 132 Run a React site on a VM

*19 min* · Udemy 135 · [Back to topics](#topics)

**Overview** — Use the project’s build command to produce browser assets. Configure the web server to serve the actual output directory. A development server and a production static build have different operating requirements.

**Example** — If the browser receives HTML but no interface appears, check the console and bundle requests. An old cached HTML file may point to a bundle removed in a newer release.

| Symptom | Inspect | Expected evidence |
| --- | --- | --- |
| Empty page | Browser network panel | JavaScript bundle loads with the right content type |
| Missing styles | CSS request path | URL matches a deployed file |
| Refresh fails on a nested route | Web server routing | Client routes return the app shell while asset requests return files |

**Deployment check** — Inspect package.json for the production build script. Serve the generated directory and verify the JS and CSS URLs. A browser refresh on a nested route also tests the server’s fallback configuration.

**Practice** — Verify the page, JavaScript bundle, CSS and a refreshed client-side route. A blank page with HTTP 200 can mean the assets failed to load.

## Check your understanding

What does a local HTTP 200 leave untested?

<details>
<summary>Show answer</summary>

The public route, hostname, TLS, browser assets and application behavior can still fail.

</details>

## AWS references

[Instance lifecycle](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-lifecycle.html) · [SSH connections](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/connect-linux-inst-ssh.html) · [Status checks](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/monitoring-system-instance-status-check.html) · [Instance families](https://docs.aws.amazon.com/ec2/latest/instancetypes/instance-types.html)

[EC2 concepts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts.html)

[Previous](120-124-Networking.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](133-137-Databases.md)
