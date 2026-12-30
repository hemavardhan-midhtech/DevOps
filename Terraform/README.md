# Terraform and infrastructure as code · Section 9

[Course directory](../Course/README.md) · [Daily log](../DAILY.md) · [Previous · Azure](../Azure/README.md) · [Next · Ansible](../Ansible/README.md)

**Lessons 167–188 completed as of December 30, 2026.** Assignment and lab execution remain unconfirmed. Next section: [Ansible](../Ansible/README.md).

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
| [179 · Multi-cloud setup in Terraform](#class-179-multi-cloud-setup-in-terraform) | 11:18 | Configure independent AWS and Azure providers in one root module. |
| [180 · Create infrastructure for a React application](#class-180-create-infrastructure-for-a-react-application) | 4:36 | Trace the dependencies for an Azure VM serving React. |
| [181 · Multi-region setup in Terraform](#class-181-multi-region-setup-in-terraform) | 8:25 | Use provider aliases and choose resource locations explicitly. |
| [182 · Terraform variables](#class-182-terraform-variables) | 36:04 | Define typed inputs, reusable locals and outputs. |
| [183 · Dynamic variables in Terraform](#class-183-dynamic-variables-in-terraform) | 22:36 | Supply environment-specific values without duplicating infrastructure. |
| [184 · Conditional expressions](#class-184-conditional-expressions) | 16:14 | Select values and optionally create resources. |
| [185 · Terraform built-in functions](#class-185-terraform-built-in-functions) | 15:36 | Transform inputs and enforce consistent naming. |
| [186 · Terraform modules](#class-186-terraform-modules) | 8:34 | Break infrastructure into reusable, versioned building blocks. |
| [187 · Creating your first Terraform module](#class-187-creating-your-first-terraform-module) | 9:58 | Build a network module with an explicit interface. |
| [188 · Guided lab VM using a VNet module](#class-188-guided-lab-vm-using-a-vnet-module) | 12:07 | Connect a VM to a module-created subnet. |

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

## Class 179 Multi-cloud setup in Terraform

*11:18* · [Back to topics](#topics)

**Overview** — Configure independent AWS and Azure providers in one root module.

**Key concepts**

Each provider has its own credentials, permissions, resources and region settings. One plan can contain operations for both clouds; a partial failure may leave resources created in only one. For independent lifecycles, separate roots and state reduce the blast radius.

**Example**

Configure AWS with `region` and AzureRM with `features {}` and an authorized subscription; the resource types `aws_s3_bucket` and `azurerm_resource_group` resolve to their respective providers.

**Practice** — Run `terraform providers` after init and identify which cloud owns each resource. Review the plan without applying.

## Class 180 Create infrastructure for a React application

*4:36* · [Back to topics](#topics)

**Overview** — Trace the dependencies for an Azure VM serving React.

**Key concepts**

A resource group contains a VNet, subnet, network security group, NIC and VM. A Linux VM can serve a compiled React site through Nginx. Public HTTP/HTTPS is for the app; restrict SSH to a trusted administrator network or use a private access path. Terraform provisions infrastructure; installing packages and serving the app are separate steps.

**Example**

```text
Resource group
  VNet → subnet → NIC → Ubuntu VM → Nginx → React build
             NSG → allowed traffic
```

**Practice** — Draw the path from browser to VM. Check the intended subnet, NIC and NSG association in the plan; do not assume the site is deployed.

## Class 181 Multi-region setup in Terraform

*8:25* · [Back to topics](#topics)

**Overview** — Use provider aliases and choose resource locations explicitly.

**Key concepts**

Provider aliases select distinct configurations, useful for separate AWS regions or identities. Azure resource locations are chosen per resource; aliases can distinguish subscriptions or credentials, but an alias alone does not set Azure region. Separate regions help isolate regional incidents only if the application and data have a tested recovery design.

**Example**

```hcl
provider "aws" {
  region = "us-east-1"
}
provider "aws" {
  alias  = "west"
  region = "us-west-2"
}
data "aws_region" "west" {
  provider = aws.west
}
```

**Practice** — Explain where a resource with `provider = aws.west` is created. For Azure, compare resource group `location` values instead.

## Class 182 Terraform variables

*36:04* · [Back to topics](#topics)

**Overview** — Define typed inputs, reusable locals and outputs.

**Key concepts**

Inputs are module parameters, locals are named expressions and outputs expose selected values to callers. Use types, descriptions, validation and sensible defaults. Output sensitivity hides some CLI display but does not encrypt state.

**Example**

```hcl
variable "environment" {
  type        = string
  description = "Deployment environment"
  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "Choose dev or prod."
  }
}
locals { name = "dailyworks-${var.environment}" }
output "name" { value = local.name }
```

**Practice** — Use `terraform console` to compare the name for dev and prod; ensure an invalid environment fails validation.

## Class 183 Dynamic variables in Terraform

*22:36* · [Back to topics](#topics)

**Overview** — Supply environment-specific values without duplicating infrastructure.

**Key concepts**

Root inputs can come from environment variables (`TF_VAR_`), `terraform.tfvars`, auto-loaded variable files, explicit `-var-file` and CLI `-var`. Explicit CLI options take priority over automatically loaded local files. Keep dev and prod state separate; changing variable files alone does not isolate state.

**Example**

```bash
terraform plan -var-file=dev.tfvars
# Use a separate initialized root/backend for production.
```

**Practice** — Create sample `dev.tfvars` and `prod.tfvars` containing only nonsecret values. Verify each plan against its own intended state.

## Class 184 Conditional expressions

*16:14* · [Back to topics](#topics)

**Overview** — Select values and optionally create resources.

**Key concepts**

The expression `condition ? true_value : false_value` selects a value; both branches need compatible types. `count` conditionally creates instances, whose addresses have indices. Changing count can destroy resources; review the plan carefully.

**Example**

```hcl
locals {
  vm_size = var.environment == "prod" ? "Standard_D2s_v5" : "Standard_B2s"
}
resource "terraform_data" "optional" {
  count = var.environment == "prod" ? 1 : 0
  input = local.vm_size
}
```

**Practice** — Compare a dev and prod plan in disposable roots; explain why the prod-to-dev change may delete an instance.

## Class 185 Terraform built-in functions

*15:36* · [Back to topics](#topics)

**Overview** — Transform inputs and enforce consistent naming.

**Key concepts**

`lower`, `replace`, `format`, `join`, `length`, `lookup`, `merge` and `cidrsubnet` handle different data types. Naming rules differ by cloud service. An Azure storage account name must be lowercase letters and digits, 3–24 characters and globally unique.

**Example**

```hcl
locals {
  tags = merge({ project = "dailyworks" }, { environment = var.environment })
  name = lower(format("%s-%s", "dailyworks", var.environment))
}
```

**Practice** — Use `terraform console` to test `lower("DailyWorks")` and `cidrsubnet("10.20.0.0/16", 8, 1)`; validate names against provider rules.

## Class 186 Terraform modules

*8:34* · [Back to topics](#topics)

**Overview** — Break infrastructure into reusable, versioned building blocks.

**Key concepts**

A root module invokes child modules, passing inputs and consuming outputs. Modules encapsulate resources but do not automatically isolate state. Pin remote module versions or immutable revisions; review inputs, outputs and security defaults.

**Example**

```text
root (dev or prod)
  ├─ module.network → subnet ID
  └─ module.compute ← subnet ID
```

**Practice** — Identify a useful module boundary for networking. Compare reusing a module with copying identical resources into each environment.

## Class 187 Creating your first Terraform module

*9:58* · [Back to topics](#topics)

**Overview** — Build a network module with an explicit interface.

**Key concepts**

Keep resources in `main.tf`, input variables in `variables.tf`, outputs in `outputs.tf`. A child VNet module can accept resource group, location and CIDRs and expose the subnet ID. The root owns provider configuration and passes aliases explicitly when needed.

**Example**

See the [module example](examples/network/README.md) for a root and a local Azure networking module.

**Practice** — Review the source path and input/output wiring, then initialize and validate in a disposable directory.

## Class 188 Guided lab VM using a VNet module

*12:07* · [Back to topics](#topics)

**Overview** — Connect a VM to a module-created subnet.

**Key concepts**

A network module can create the VNet and subnet, while the root or compute module attaches the NIC using the exported subnet ID. This reference supplies a dependency automatically. A VM also requires an image, OS disk and authenticated administration; keep credentials outside source control.

**Example**

```hcl
# Inside a NIC resource:
# ip_configuration {
#   name                          = "internal"
#   subnet_id                     = module.network.subnet_id
#   private_ip_address_allocation = "Dynamic"
# }
```

**Practice** — Trace the dependency from VM to NIC to subnet. Plan, verify private networking, and destroy only the isolated resources if you independently complete the lab.

## From infrastructure to configuration

| Stage | Input | Evidence to capture |
| --- | --- | --- |
| Plan | Root, providers, inputs, state | Reviewed proposed changes |
| Provision | Approved plan | Resource IDs, subnet and VM addresses |
| Configure | [Ansible inventory](../Ansible/README.md) | Connectivity and configuration results |
| Verify | Service endpoint | HTTP response, logs and cleanup status |

## Practice assignments

| Activity | Status |
| --- | --- |
| Azure VM with Terraform | Unconfirmed |
| AWS VM networking | Unconfirmed |
| React on Azure VM | Unconfirmed |
| EpicBook with AWS modules and RDS | Unconfirmed |
| Book Review Terraform project | Unconfirmed |
| Drift and policy review | Unconfirmed |
| Terraform quiz | Unconfirmed |

Class 188 is a guided lecture; watching it does not confirm successful lab execution. [Example files](examples/network/README.md) are study exercises, not deployment evidence.

## Check your understanding

Someone changed a setting in the portal and the next plan proposes reverting it. Should you apply immediately?

<details>
<summary>Show answer</summary>

Check why the setting changed. If it was an approved fix, update the configuration and review a fresh plan. If accidental, assess the impact of restoring the intended setting.

</details>

## References

These are original study notes based on the [Udemy outline](https://www.udemy.com/course/devops-for-beginners-docker-k8s-cloud-cicd-4-projects/), updated through session 188 on December 30. Numbering is reconstructed from the December 28 player baseline (Terraform starts at 167) and the December 30 public Udemy curriculum: 22 timed Terraform lectures followed by Ansible. Direct verification of the signed-in player on December 30 was unavailable. Untimed assignments/quizzes are not numbered or marked complete. The exercises are suggested practice. Lesson progress is tracked separately from lab evidence.

[Terraform overview](https://developer.hashicorp.com/terraform/intro) · [State](https://developer.hashicorp.com/terraform/language/state) · [Plan](https://developer.hashicorp.com/terraform/cli/commands/plan)


[Install](https://developer.hashicorp.com/terraform/install) · [Validate](https://developer.hashicorp.com/terraform/cli/commands/validate) · [Providers](https://developer.hashicorp.com/terraform/language/providers/requirements) · [Sensitive data](https://developer.hashicorp.com/terraform/language/state/sensitive-data) · [Azure authentication](https://learn.microsoft.com/en-us/azure/developer/terraform/authenticate-to-azure-with-service-principle) · [Storage accounts](https://learn.microsoft.com/en-us/azure/storage/common/storage-account-create)


[Provider configuration](https://developer.hashicorp.com/terraform/language/providers/configuration) · [Input variables](https://developer.hashicorp.com/terraform/language/values/variables) · [Conditional expressions](https://developer.hashicorp.com/terraform/language/expressions/conditionals) · [Functions](https://developer.hashicorp.com/terraform/language/functions) · [Modules](https://developer.hashicorp.com/terraform/language/modules)
