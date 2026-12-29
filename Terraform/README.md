# Terraform and infrastructure as code · Section 9

[Course directory](../Course/README.md) · [Daily log](../DAILY.md) · [Previous · Azure](../Azure/README.md)

**Completed through 178 · Terraform providers.** Next lesson · 179 · Multi-cloud setup in Terraform.

## Topics

| Lesson | Time | What you’ll learn |
| --- | --- | --- |
| [167 · Terraform introduction](#class-167-terraform-introduction) | 4 min | Connect a cloud object to its Terraform address. |
| [168 · Infrastructure as Code](#class-168-infrastructure-as-code) | 12 min | Describe the desired state and review differences. |
| [169 · Why Terraform](#class-169-why-terraform) | 10 min | Evaluate repeatability, reviewability and provider differences. |
| [170 · Installing Terraform](#class-170-installing-terraform) | 2:07 | Verify which Terraform executable your shell uses. |
| [171 · First Terraform script](#class-171-first-terraform-script) | 38:17 | Read a configuration and follow a change from initialization to cleanup. |
| [172 · Terraform for Azure](#class-172-terraform-for-azure) | 20:01 | Explain which identity acts in which subscription. |
| [173 · Create an Azure storage account](#class-173-create-an-azure-storage-account) | 17:05 | Connect a storage account to its resource group. |
| [174 · Terraform resources](#class-174-terraform-resources) | 5:12 | Distinguish a Terraform address from a remote object name. |
| [175 · Debugging Terraform](#class-175-debugging-terraform) | 2:28 | Use the first failing command to narrow down the problem. |
| [176 · Troubleshooting practice](#class-176-troubleshooting-practice) | 3:19 | Correct a broken reference and verify the fix. |
| [177 · Terraform state](#class-177-terraform-state) | 20:25 | Explain how Terraform recognizes existing infrastructure. |
| [178 · Terraform providers](#class-178-terraform-providers) | 11:06 | Separate provider requirements from provider configuration. |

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

## Class 170 Installing Terraform

*2:07* · [Back to topics](#topics)

**Overview** — Install the CLI for the operating system where you will run it. Windows PowerShell and Ubuntu under WSL can have different search paths and executables. Reopen the terminal after changing PATH.

**Example** — In PowerShell, run `Get-Command terraform`. In Bash, run `command -v terraform`. Then run `terraform version` in the same terminal.

**Practice** — If VS Code cannot find Terraform but PowerShell can, compare the selected shell and executable path before reinstalling.

## Class 171 First Terraform script

*38:17* · [Back to topics](#topics)

**Overview** — Put related Terraform files in a dedicated working directory. Terraform reads the top-level .tf files together. A provider connects to an API, a resource defines the desired object and an output exposes a useful result.

**Example** — The Azure example below creates a resource group and uses its name in a storage account. Read the proposed resource addresses before approving anything.

| Command | What to check |
| --- | --- |
| `terraform init` | Initialize the backend and install providers and modules. |
| `terraform fmt -check` | Check formatting without rewriting files. |
| `terraform validate` | Check syntax and internal consistency after initialization. |
| `terraform plan` | Inspect additions, updates, replacements and removals. |
| `terraform apply` | Review and approve only intended changes in an authorized environment. |
| `terraform plan -destroy` | Preview cleanup. Confirm the exact scope before any destroy operation. |

**Practice** — Identify the command that previews changes and the separate step that actually makes them.

## Class 172 Terraform for Azure

*20:01* · [Back to topics](#topics)

**Overview** — A service principal represents an application in Microsoft Entra ID. Its Azure role assignments determine permitted actions and scope. A valid login can still lack permission to create a resource. Use a dedicated sandbox and limit access to the intended scope.

**Example** — A principal with access only to an existing resource group may create storage there but lack the subscription-level permission to create another group.

| Setting | Purpose |
| --- | --- |
| `ARM_TENANT_ID` | Which directory holds the identity |
| `ARM_SUBSCRIPTION_ID` | Which subscription receives resources |
| `ARM_CLIENT_ID` | Which application is signing in |
| `ARM_CLIENT_SECRET` | Credential for secret-based authentication only |

For CI, prefer short-lived federated credentials where available. Keep secrets out of .tf files, terminal screenshots and Git. Never paste credential values into a troubleshooting report.

**Practice** — Distinguish an expired credential from a successful login followed by an authorization error. Check the tenant, subscription and role scope privately.

## Class 173 Create an Azure storage account

*17:05* · [Back to topics](#topics)

**Overview** — Choose a globally unique storage account name containing 3–24 lowercase letters or digits. Review location, performance tier and replication before deployment. A storage account provides the service boundary. A blob container organizes blobs inside it.

**Example** — Standard with locally redundant storage (LRS) is a possible lab choice. LRS keeps copies within one physical location in the primary region. Consider a different redundancy option for a zone outage requirement.

### Read the Azure configuration

This illustrative configuration assumes an authorized Azure identity and subscription. Applying it can create billable resources. The name below is a placeholder and may already be taken.

```hcl
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "lab" {
  name     = "rg-books-lab"
  location = "Central India"
}

resource "azurerm_storage_account" "reports" {
  name                     = "replacewithuniquename"
  resource_group_name      = azurerm_resource_group.lab.name
  location                 = azurerm_resource_group.lab.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

output "reports_id" {
  value = azurerm_storage_account.reports.id
}
```

**Expected plan** — In a fresh workspace with only these resources, expect two additions. The output reads the storage account ID. It creates no third resource.

**Practice** — Find the two references to the resource group below. Predict what Terraform must create first and why.

## Class 174 Terraform resources

*5:12* · [Back to topics](#topics)

**Overview** — A resource block has a provider-defined type and a local label. Terraform combines them into an address. Arguments describe desired settings. Attributes such as the remote ID can become known only after creation.

**Example** — In `azurerm_storage_account.reports`, the local label is `reports`. The Azure name comes from the name argument. A reference to the group name establishes a dependency.

**Practice** — Explain why renaming a local label without recording the address move can produce an unexpected replacement plan. Review the plan before proceeding.

## Class 175 Debugging Terraform

*2:28* · [Back to topics](#topics)

**Overview** — Read the diagnostic, file location and resource address. Start with syntax and initialization. Then inspect the active identity, target subscription and service constraints. Change one cause at a time.

**Example** — A missing quote prevents parsing. An invalid Azure credential can pass a configuration check but fail during planning.

| Symptom | First check |
| --- | --- |
| Parse error | Inspect the indicated line and preceding quotes or braces. |
| Missing provider | Confirm the working directory, then initialize it. |
| Undeclared resource | Compare the reference with the actual local label. |
| Authorization failed | Check the principal, action and target scope. |
| Name already taken | Review the service’s naming rules and choose an available name. |

**Practice** — Match each error in the table to the first useful check. Keep sensitive output out of shared logs.

## Class 176 Troubleshooting practice

*3:19* · [Back to topics](#topics)

**Overview** — Compare each reference with the declared resource type and label. A typo in a local label can prevent Terraform from constructing the dependency graph before it contacts Azure.

**Example** — Suppose a block declares `azurerm_resource_group.lab` but the storage account references `azurerm_resource_group.labs.name`. The extra s refers to an undeclared resource.

**Practice** — Correct the reference, run validation after initialization, then inspect the proposed resource count. No deployment is needed for this exercise.

## Class 177 Terraform state

*20:25* · [Back to topics](#topics)

**Overview** — State associates Terraform addresses with remote object IDs. Planning normally checks the remote objects and compares them with configuration. State can contain sensitive values. Use access-controlled storage, enable recovery and use locking where supported.

**Example** — If someone manually changes a managed tag, the next plan may propose restoring it. If a plan unexpectedly shows every resource as new, check the backend and workspace before proceeding.

| File | Purpose | Git handling |
| --- | --- | --- |
| `main.tf` | Desired configuration | Commit after checking for secrets. |
| `.terraform.lock.hcl` | Provider selections and checksums | Commit for repeatable provider installation. |
| `.terraform/` | Local initialization artifacts | Exclude. |
| `terraform.tfstate` and backups | Object mappings and recorded attributes | Protect outside Git. |
| Saved plans | Proposed changes and possibly sensitive inputs | Keep private. |

**Practice** — Explain why deleting state to clear an error can leave real resources running and make a later plan misleading.

## Class 178 Terraform providers

*11:06* · [Back to topics](#topics)

**Overview** — A provider is a plugin that implements operations against a service API. The required_providers block declares its source and version constraints. A provider block configures a specific connection. Initialization installs compatible plugins and records selected versions in the dependency lock file.

**Example** — The local name `azurerm` resolves to `hashicorp/azurerm`. The provider manages Azure resources. A backend has a separate job, storing Terraform state.

**Review scenario** — A teammate can run `terraform init` but cannot create storage. Initialization confirms plugin installation in this example. Check which principal the provider uses, the chosen subscription and the principal’s permissions on the target resource group.

**Practice** — Use `terraform providers` in an initialized practice directory. Explain why installing the Azure provider alone cannot grant access to a subscription.

## Check your understanding

Someone changed a setting in the portal and the next plan proposes reverting it. Should you apply immediately?

<details>
<summary>Show answer</summary>

Check why the setting changed. If it was an approved fix, update the configuration and review a fresh plan. If accidental, assess the impact of restoring the intended setting.

</details>

## References

These are original study notes based on the [Udemy outline](https://www.udemy.com/course/devops-for-beginners-docker-k8s-cloud-cicd-4-projects/), updated through session 178 on December 29. The exercises are suggested practice. Lesson progress is tracked separately from lab evidence.

[Terraform overview](https://developer.hashicorp.com/terraform/intro) · [State](https://developer.hashicorp.com/terraform/language/state) · [Plan](https://developer.hashicorp.com/terraform/cli/commands/plan)


[Install](https://developer.hashicorp.com/terraform/install) · [Validate](https://developer.hashicorp.com/terraform/cli/commands/validate) · [Providers](https://developer.hashicorp.com/terraform/language/providers/requirements) · [Sensitive data](https://developer.hashicorp.com/terraform/language/state/sensitive-data) · [Azure authentication](https://learn.microsoft.com/en-us/azure/developer/terraform/authenticate-to-azure-with-service-principle) · [Storage accounts](https://learn.microsoft.com/en-us/azure/storage/common/storage-account-create)
