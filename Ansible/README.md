# Ansible and configuration management · Section 10

[Course directory](../Course/README.md) · [Daily log](../DAILY.md) · [Previous · Terraform](../Terraform/README.md)

**Completed through 198 · Understanding inventory (December 30, 2026).** Next lesson: 199 · Configure passwordless SSH using Terraform.

Numbering is reconstructed from the December 28 player baseline (Terraform starts at 167) and the December 30 public Udemy curriculum: 22 timed Terraform lectures followed by Ansible. Direct verification of the signed-in player on December 30 was unavailable. Untimed assignments/quizzes are not numbered or marked complete.

## Topics

| Lesson | Time | What you’ll learn |
| --- | --- | --- |
| [189 · Ansible configuration management](#class-189-ansible-configuration-management) | 3:07 | Explain where Ansible fits after provisioning. |
| [190 · Why Ansible matters](#class-190-why-ansible-matters) | 21:14 | Understand agentless, repeatable host configuration. |
| [191 · Ansible vs Python vs Shell](#class-191-ansible-vs-python-vs-shell) | 7:39 | Choose an automation tool for the problem. |
| [192 · How Ansible works](#class-192-how-ansible-works) | 13:36 | Follow a task from the control node to managed hosts. |
| [193 · Installing Ansible on Linux](#class-193-installing-ansible-on-linux) | 8:40 | Prepare a Linux control node and verify commands. |
| [194 · Installing Ansible on Windows](#class-194-installing-ansible-on-windows) | 7:59 | Use WSL as a Linux control environment. |
| [195 · Ansible installation steps](#class-195-ansible-installation-steps) | 3:30 | Confirm dependencies and executable paths before automation. |
| [196 · Setting up your development environment](#class-196-setting-up-your-development-environment) | 4:19 | Organize a source-controlled automation workspace. |
| [197 · Setting up SSH access](#class-197-setting-up-ssh-access) | 22:07 | Authenticate to hosts safely using SSH keys. |
| [198 · Understanding inventory](#class-198-understanding-inventory) | 28:53 | Group hosts and inspect their connection variables. |

## Class 189 Ansible configuration management

*3:07* · [Back to topics](#topics)

**Overview** — Explain where Ansible fits after provisioning.

**Key concepts**

Terraform manages infrastructure objects and Ansible configures operating systems and applications. The control node reads an inventory and runs tasks against managed hosts using modules. Playbooks describe ordered plays, and roles organize reusable tasks, defaults, handlers and templates.

**Example**

```text
Git → Terraform → VMs + host addresses → Ansible inventory → packages/config → service checks
```

**Practice** — Describe which tool should create a VM and which should configure Nginx.

## Class 190 Why Ansible matters

*21:14* · [Back to topics](#topics)

**Overview** — Understand agentless, repeatable host configuration.

**Key concepts**

Ansible can use SSH for Linux and WinRM or SSH for supported Windows targets. No persistent Ansible agent is normally needed on managed nodes. Many modules are idempotent: once the desired state exists, repeat runs report no change. Shell and command tasks do not automatically provide this guarantee.

**Example**

`ansible.builtin.package` with `state: present` expresses a package requirement; a raw install command may require explicit guards.

**Practice** — Explain why a successful second run should usually report fewer changes and what exceptions might be legitimate.

## Class 191 Ansible vs Python vs Shell

*7:39* · [Back to topics](#topics)

**Overview** — Choose an automation tool for the problem.

**Key concepts**

| Tool | Best fit | Trade-off |
| --- | --- | --- |
| Bash | Short local command pipelines | Error handling and portability need care |
| Python | API clients, data transforms, complex logic | Dependencies and custom code |
| Ansible | Consistent configuration across hosts | Inventory, connectivity and module knowledge |

**Example**

Use Bash to inspect disk usage, Python for parsing JSON from APIs and Ansible to ensure Nginx is installed across a fleet.

**Practice** — Choose one tool to configure ten servers and another to process monitoring event JSON. Explain your reasoning.

## Class 192 How Ansible works

*13:36* · [Back to topics](#topics)

**Overview** — Follow a task from the control node to managed hosts.

**Key concepts**

Inventory resolves target hosts and variables. A play selects hosts; tasks use modules that run via the connection plugin. The results report `ok`, `changed`, `failed` or `unreachable`. Most Linux modules need Python on the target; privileged tasks may require `become: true`.

**Example**

```text
Control node → inventory group → SSH connection → task/module → host result
```

**Practice** — Given `unreachable` versus `failed`, choose whether to inspect SSH/network/identity first or the task/module error.

## Class 193 Installing Ansible on Linux

*8:40* · [Back to topics](#topics)

**Overview** — Prepare a Linux control node and verify commands.

**Key concepts**

Choose a supported Python version and an installation method appropriate for your distribution. Use a virtual environment or pipx to isolate dependencies; `ansible-core` includes built-in modules, while the full Ansible package bundles additional collections.

**Example**

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install ansible-core
ansible --version
```

**Practice** — Check executable and Python paths with `ansible --version`. Install `python3-venv` using the distro package manager if needed.

## Class 194 Installing Ansible on Windows

*7:59* · [Back to topics](#topics)

**Overview** — Use WSL as a Linux control environment.

**Key concepts**

Native Windows is not supported as an Ansible control node. On Windows, use WSL for learning or a supported Linux control environment. Windows can be a managed node when appropriate Windows connection settings and modules are configured.

**Example**

```powershell
wsl --status
wsl --list --verbose
# If no WSL distribution is configured:
wsl --install -d Ubuntu
```

**Practice** — Open Ubuntu and run the Linux installation commands from class 193. Verify the shell and Ansible version before managing hosts.

## Class 195 Ansible installation steps

*3:30* · [Back to topics](#topics)

**Overview** — Confirm dependencies and executable paths before automation.

**Key concepts**

Check Python, Ansible, inventory and SSH tooling independently. Do not install duplicate system-wide and virtual-environment copies unless needed. Keep the environment reproducible with a documented version.

**Example**

```bash
python3 --version
command -v ansible
ansible --version
ssh -V
```

**Practice** — Record versions locally, run `ansible-doc ansible.builtin.ping` and identify the active config file.

## Class 196 Setting up your development environment

*4:19* · [Back to topics](#topics)

**Overview** — Organize a source-controlled automation workspace.

**Key concepts**

Use VS Code with YAML and Ansible extensions for indentation, schema guidance and linting. Typical files include `ansible.cfg`, `inventory.ini`, `group_vars/` and `playbooks/`. Keep private keys, private inventories and credentials outside version control.

**Example**

```text
ansible-lab/
  ansible.cfg
  inventory.ini
  group_vars/
  playbooks/
```

**Practice** — Open the example inventory in VS Code and run `ansible-inventory -i inventory.ini --graph` to verify structure.

## Class 197 Setting up SSH access

*22:07* · [Back to topics](#topics)

**Overview** — Authenticate to hosts safely using SSH keys.

**Key concepts**

The private key stays on the control node; the public key is authorized on the target. Verify the host fingerprint through a trusted channel and keep host-key checking enabled. Network rules must permit SSH from authorized sources only. Key authentication can still require a passphrase or sudo authorization.

**Example**

```bash
ssh-keygen -t ed25519 -f ~/.ssh/ansible_lab
ssh-copy-id -i ~/.ssh/ansible_lab.pub ubuntu@192.0.2.10
ssh -i ~/.ssh/ansible_lab ubuntu@192.0.2.10
```

**Practice** — Replace the documentation-only address with an authorized lab host. Verify key permissions and host fingerprints; never commit the private key.

## Class 198 Understanding inventory

*28:53* · [Back to topics](#topics)

**Overview** — Group hosts and inspect their connection variables.

**Key concepts**

Inventory is the source of target hosts and groups. Static INI/YAML files are useful for small labs; dynamic inventory plugins discover infrastructure from a cloud API. `ansible_host`, `ansible_user`, `ansible_port` and group variables control connections. `all` includes every host; use `--limit` to restrict a run.

**Example**

```ini
[web]
web1 ansible_host=192.0.2.10
web2 ansible_host=192.0.2.11
[web:vars]
ansible_user=ubuntu
```

**Practice** — Use `ansible-inventory -i inventory.ini --graph` and `--list`. For authorized hosts run `ansible web -i inventory.ini -m ansible.builtin.ping --limit web1`; this checks Ansible connectivity and Python, not ICMP.

## Review · Terraform versus Ansible

| Concern | Terraform | Ansible |
| --- | --- | --- |
| Create or change cloud resources | Resource graph, providers, plan and state | Can call cloud modules, but typically consumes provisioned hosts here |
| Maintain server configuration | Possible through provisioners, usually avoid for routine config | Modules, inventory, playbooks and roles |
| Detect unexpected differences | Review plan and remote observations | Review task results and supported check-mode output |
| Reliability | Repeatable provisioning and reviewed change scope | Consistent host setup, targeted rollout and repeat runs |

![From Terraform provision to Ansible inventory and connectivity checks](workflow.svg)

## Practice and evidence

[Offline inventory exercise](examples/README.md) — inspect groups and run a local connectivity check. These examples are optional revision work; they have not been reported as completed by the learner.

| Remaining activity | Status |
| --- | --- |
| Team-ready Ansible workstation assignment | Unconfirmed |
| Terraform and Ansible ad-hoc command assignment | Unconfirmed |
| Multi-play website assignment | Unconfirmed |
| Mini Finance project | Unconfirmed |
| EpicBook production project | Unconfirmed |
| AI-assisted change risk review / quiz | Unconfirmed |

## Check your understanding

Why can the Ansible ping module fail when ICMP ping works? SSH authentication, target Python or inventory connection settings can be wrong even when the host responds to ICMP.

## References

Original revision notes, not a transcript or lab execution record. [Udemy curriculum](https://www.udemy.com/course/devops-for-beginners-docker-k8s-cloud-cicd-4-projects/) · [Ansible getting started](https://docs.ansible.com/projects/ansible/latest/getting_started/index.html) · [Installation](https://docs.ansible.com/projects/ansible/latest/installation_guide/intro_installation.html) · [Inventory](https://docs.ansible.com/projects/ansible/latest/getting_started/get_started_inventory.html) · [Connection details](https://docs.ansible.com/projects/ansible/latest/inventory_guide/connection_details.html)
