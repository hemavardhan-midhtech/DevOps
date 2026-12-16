# EC2 and React

[Previous](120-124-Networking.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](133-137-Databases.md)

**Learning goal** — Explain why a running VM can still serve a broken website.

Classes 125–132 · AWS in progress · [Course index](../../Course/README.md)

## Class 125 AWS compute choices

*4 min* · **EC2 provides virtual machines.**

Containers package an application and its dependencies. Lambda runs code in response to events. Choose by runtime requirements, control, scaling and operational effort.

**Practice** — Compare hosting a long-running web process with reacting to a new report upload. Decide who manages the operating system in each design.

## Class 126 Virtual machines

*6 min* · **A virtual machine has its own guest operating system, virtual CPUs, memory, network interfaces and storage.**

Its resources come from an underlying host.

**Practice** — Compare `uname -sr`, `nproc` and `free -h` on the intended machine. Record which environment produced each reading.

## Class 127 EC2 fundamentals

*4 min* · **An EC2 instance is a virtual server launched from an image.**

Stopping an EBS-backed instance can leave storage charges. Terminating it can delete volumes according to their settings.

**Practice** — Before changing state, identify durable data, attached storage and any address the application depends on.

## Class 128 EC2 components

*6 min* · **An AMI supplies the starting image.**

Instance type sets capacity. Subnet, security groups and addresses control connectivity. A role provides application access to AWS. User data can automate initial setup.

**Practice** — Write a launch checklist. Keep credentials out of user data. Decide which settings must be identical when replacing an instance.

## Class 129 Instance families and sizes

*9 min* · **General-purpose, compute-optimized and memory-optimized families target different constraints.**

Select capacity from measurements. Burstable types also require attention to sustained CPU demand.

**Practice** — Compare latency, CPU, memory and storage wait during a test. A larger CPU will not resolve every slow database call.

## Class 130 First instance launch

*14 min* · **Review Region, image, type, networking, storage and cost together.**

Wait for status checks, then independently verify that the application is ready.

**Practice** — Record the intended access method, expected service port and teardown plan. A running instance can still have an unavailable web server.

## Class 131 SSH and the HTTP service

*8 min* · **Remote access depends on the image’s login user, the approved access path and correct credentials.**

The Apache service commonly uses `httpd` on Amazon Linux and `apache2` on Ubuntu.

**Practice** — On your authorized lab host, check `systemctl is-active httpd` or its Ubuntu equivalent. Compare `curl -I http://127.0.0.1/` with the intended site URL.

## Class 132 Run a React site on a VM

*19 min* · **Use the project’s build command to produce browser assets.**

Configure the web server to serve the actual output directory. A development server and a production static build have different operating requirements.

**Practice** — Verify the page, JavaScript bundle, CSS and a refreshed client-side route. A blank page with HTTP 200 can mean the assets failed to load.

## Check your understanding

What does a local HTTP 200 leave untested?

<details>
<summary>Show answer</summary>

The public route, hostname, TLS, browser assets and application behavior can still fail.

</details>

## AWS references

[EC2 concepts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts.html)

[Previous](120-124-Networking.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](133-137-Databases.md)
