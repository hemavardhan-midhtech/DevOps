# Azure network module · revision exercise

[Terraform class 187](../../README.md#class-187-creating-your-first-terraform-module)

This example is a minimal root module with a reusable VNet/subnet child. It is original practice material, not evidence of an executed lab. No VM, public IP, or internet ingress is created.

```text
network/
  main.tf
  modules/network/main.tf
```

From this directory, authenticate using an authorized Azure test subscription and keep credentials outside Git. Install compatible Terraform and Azure CLI tooling. Set `ARM_SUBSCRIPTION_ID` to the intended subscription after checking `az account show`.

```bash
terraform fmt -check -recursive
terraform init
terraform validate
terraform plan
```

Check the resource group, VNet CIDR and subnet CIDR. The root references the exported subnet ID, ready for a NIC in a separate exercise. A plan reads cloud APIs; it does not provision resources. Only apply in a dedicated lab after approval and cost review. If you apply, review a destroy plan before cleaning up the lab.

Keep local state, `.terraform/`, plans, secret variable files and credentials out of Git. Commit the dependency lock file when initializing a real project. 
