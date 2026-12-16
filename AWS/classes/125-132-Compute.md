# EC2 and React

[Previous](120-124-Networking.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](133-137-Databases.md)

**Learning goal** — Explain why a running VM can still serve a broken website.

Classes 125–132 · AWS in progress · [Course index](../../Course/README.md)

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

*4 min* · [Back to topics](#topics)

**Overview** — EC2 provides virtual machines. Containers package an application and its dependencies. Lambda runs code in response to events. Choose by runtime requirements, control, scaling and operational effort.

**Example** — A legacy server requiring custom OS packages fits a VM. A short thumbnail job triggered by an upload may fit Lambda. Containers suit a repeatable application environment.

**Practice** — Compare hosting a long-running web process with reacting to a new report upload. Decide who manages the operating system in each design.

## Class 126 Virtual machines

*6 min* · [Back to topics](#topics)

**Overview** — A virtual machine has its own guest operating system, virtual CPUs, memory, network interfaces and storage. Its resources come from an underlying host.

**Example** — A host laptop may have 16 GB of memory while a guest sees only 4 GB. Size the application using the limits it actually sees.

**Practice** — Compare `uname -sr`, `nproc` and `free -h` on the intended machine. Record which environment produced each reading.

## Class 127 EC2 fundamentals

*4 min* · [Back to topics](#topics)

**Overview** — An EC2 instance is a virtual server launched from an image. Stopping an EBS-backed instance can leave storage charges. Terminating it can delete volumes according to their settings.

**Example** — A reboot normally keeps the attached EBS volume. A stop and start can change an automatically assigned public IPv4 address. Termination follows each volume’s deletion setting.

**Practice** — Before changing state, identify durable data, attached storage and any address the application depends on.

## Class 128 EC2 components

*6 min* · [Back to topics](#topics)

**Overview** — An AMI supplies the starting image. Instance type sets capacity. Subnet, security groups and addresses control connectivity. A role provides application access to AWS. User data can automate initial setup.

**Example** — If a replacement boots the wrong software, compare its image ID and initialization logs. If it boots correctly but cannot read reports, check its instance role.

**Practice** — Write a launch checklist. Keep credentials out of user data. Decide which settings must be identical when replacing an instance.

## Class 129 Instance families and sizes

*9 min* · [Back to topics](#topics)

**Overview** — General-purpose, compute-optimized and memory-optimized families target different constraints. Select capacity from measurements. Burstable types also require attention to sustained CPU demand.

**Example** — A CPU-bound image conversion job may benefit from more compute. A process that spends most of its time waiting on database queries needs a different investigation.

**Practice** — Compare latency, CPU, memory and storage wait during a test. A larger CPU will not resolve every slow database call.

## Class 130 First instance launch

*14 min* · [Back to topics](#topics)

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

**Practice** — Record the intended access method, expected service port and teardown plan. A running instance can still have an unavailable web server.

## Class 131 SSH and the HTTP service

*8 min* · [Back to topics](#topics)

**Overview** — Remote access depends on the image’s login user, the approved access path and correct credentials. The Apache service commonly uses `httpd` on Amazon Linux and `apache2` on Ubuntu.

**Apache setup for a lab VM** — Use the row for your operating system on an authorized test instance. These commands install Apache, start it and enable startup after reboot. Check that another server is not already using port 80.

| Operating system | Install | Start and enable |
| --- | --- | --- |
| Amazon Linux 2023 | `sudo dnf install httpd` | `sudo systemctl enable --now httpd` |
| Ubuntu | `sudo apt update && sudo apt install apache2` | `sudo systemctl enable --now apache2` |

**Example** — An SSH session proves that the management path works. A local web request checks the HTTP process. An external request also exercises routing and the public endpoint.

**Practice** — On your authorized lab host, check `systemctl is-active httpd` or its Ubuntu equivalent. Compare `curl -I http://127.0.0.1/` with the intended site URL.

## Class 132 Run a React site on a VM

*19 min* · [Back to topics](#topics)

**Overview** — Use the project’s build command to produce browser assets. Configure the web server to serve the actual output directory. A development server and a production static build have different operating requirements.

**Example** — If the browser receives HTML but no interface appears, check the console and bundle requests. An old cached HTML file may point to a bundle removed in a newer release.

| Symptom | Inspect | Expected evidence |
| --- | --- | --- |
| Empty page | Browser network panel | JavaScript bundle loads with the right content type |
| Missing styles | CSS request path | URL matches a deployed file |
| Refresh fails on a nested route | Web server routing | Client routes return the app shell while asset requests return files |

**Practice** — Verify the page, JavaScript bundle, CSS and a refreshed client-side route. A blank page with HTTP 200 can mean the assets failed to load.

## Check your understanding

What does a local HTTP 200 leave untested?

<details>
<summary>Show answer</summary>

The public route, hostname, TLS, browser assets and application behavior can still fail.

</details>

## AWS references

[EC2 concepts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts.html)

[Previous](120-124-Networking.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](133-137-Databases.md)
