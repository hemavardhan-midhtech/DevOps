# Terraform and infrastructure as code · Section 9

[Course directory](../Course/README.md) · [Daily log](../DAILY.md) · [Previous · Azure](../Azure/README.md)

**Completed through 169 · Why Terraform?** Next is 170 · Installing Terraform. Start by explaining a plan in plain language before running any commands.

## Topics

| Lesson | Time | What you’ll learn |
| --- | --- | --- |
| [167 · Terraform introduction](#class-167-terraform-introduction) | 4 min | Connect a cloud object to its Terraform address. |
| [168 · Infrastructure as Code](#class-168-infrastructure-as-code) | 12 min | Describe the desired state and review differences. |
| [169 · Why Terraform](#class-169-why-terraform) | 10 min | Evaluate repeatability, reviewability and provider differences. |

## Class 167 Terraform introduction

*4 min* · [Back to topics](#topics)

**Overview** — Terraform reads configuration, uses providers to communicate with service APIs and keeps state to associate resource addresses with real objects. A provider implements operations. A resource block describes something Terraform should manage.

**Example** — In aws_vpc.lab, aws_vpc identifies the resource type and lab is the local name. State links that address to a particular VPC ID.

| Term | Role in a change |
| --- | --- |
| Configuration | Files describing desired infrastructure |
| Provider | Plugin that communicates with a service API |
| Resource | A managed object, such as a VPC |
| State | Mapping between Terraform addresses and actual objects |
| Plan | Proposed actions based on the current comparison |

**Practice** — Explain which component knows the cloud API and which remembers the existing VPC ID.

## Class 168 Infrastructure as Code

*12 min* · [Back to topics](#topics)

**Overview** — Infrastructure as Code (IaC) puts infrastructure definitions under version control. A declarative configuration describes the desired result. A plan compares it with state and provider observations. Drift occurs when the actual environment diverges from the definition.

**Example** — Someone changes a tag manually. The next plan may propose restoring the configured value. First decide whether the manual change should become permanent.

### Read a configuration

This standalone reading example declares an input and calculates a label. It has no cloud resources.

```hcl
variable "environment" {
  type    = string
  default = "lab"
}

locals {
  app_name = "books-${var.environment}"
}

output "app_name" {
  value = local.app_name
}
```

The default produces `books-lab`. Predict what the output becomes if you supply `test`. A variable accepts input, a local gives a computed expression a name and an output exposes the result.

**Practice** — Name the Git change, plan evidence and service check you would expect before accepting a change to a subnet.

## Class 169 Why Terraform

*10 min* · [Back to topics](#topics)

**Overview** — Terraform gives teams a common workflow across providers. Modules can package repeated designs. References express dependencies between resources. Each provider has its own resource types, permissions and lifecycle behavior, so moving clouds still requires design work.

**Example** — A reviewed plan shows that a change would replace a database. Pause to check the resource address, backups, downtime and migration options before approval.

### How to review a proposed change

| Plan symbol | Meaning | Review question |
| --- | --- | --- |
| `+` | Create | Is the account, location and cost expected? |
| `~` | Update in place | Could a setting interrupt traffic? |
| `-/+` | Destroy, then create a replacement | How will data and availability be protected? |
| `+/-` | Create replacement before removal | Is there enough quota for both? |
| `-` | Destroy | Who confirmed that this object can be removed? |

**Workflow preview** — Initialize the working directory, validate the configuration, review the plan and apply only an approved change. Recheck both the plan and the application afterward. Keep state files, credentials and saved plans out of public Git history.

**Practice** — Compare a manual portal change with a reviewed Terraform change. Which evidence would help another engineer reproduce or reverse it?

## Check your understanding

Someone changed a setting in the portal and the next plan proposes reverting it. Should you apply immediately?

<details>
<summary>Show answer</summary>

Check why the setting changed. If it was an approved fix, update the configuration and review a fresh plan. If accidental, assess the impact of restoring the intended setting.

</details>

## References

These are original study notes based on the December 28 Udemy outline. The exercises are suggested practice. Lesson progress is tracked separately from lab evidence.

[Terraform overview](https://developer.hashicorp.com/terraform/intro) · [State](https://developer.hashicorp.com/terraform/language/state) · [Plan](https://developer.hashicorp.com/terraform/cli/commands/plan)
