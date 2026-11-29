# EduVerse Production Terraform

## Project overview

This Terraform project manages selected resources in the existing EduVerse production deployment in Azure.

- **Environment:** Production
- **Region:** East Asia

## Existing infrastructure managed by Terraform

Terraform manages these five existing resources:

- AKS cluster: `aks-eduverse-prod`
- Azure Container Registry: `eduverseacr37776`
- AKS-to-ACR `AcrPull` role assignment
- PostgreSQL Flexible Server: `eduverse-pg-34614`
- PostgreSQL firewall rule: `allow-aks-egress`

## Infrastructure intentionally not managed independently

The AKS-managed VNet, subnets, network security group, load balancer, public IPs, VM scale set, DNS zone, and managed identities remain under AKS control.

These resources are created or reconciled by AKS and its enabled services. Managing them independently with Terraform could conflict with AKS or cause unintended infrastructure changes. Keep their configuration within the AKS resource unless a separately reviewed migration changes ownership.

## Project structure

### Root Terraform files

- `main.tf` declares the AKS/ACR module and the PostgreSQL server and firewall rule.
- `variables.tf` declares project input variables.
- `terraform.tfvars` supplies local production values; do not publish its contents.
- `provider.tf` declares the AzureRM provider.
- `backend.tf` configures the Azure Storage remote state backend. Keep backend settings and state handling unchanged without approval.
- `outputs.tf` exposes selected resource names and IDs.
- `.terraform.lock.hcl` records provider selections for reproducible initialization.

### Modules

- `modules/aks-acr` defines the existing ACR, AKS cluster, and `AcrPull` role assignment.
- `modules/networking` is currently unused. It defines resources that would create a resource group, VNet, subnet, and NSG. Do not activate it for this production deployment without review; AKS-managed networking remains under AKS control.

Files with backup or save suffixes are not active Terraform configuration files. Treat them as historical copies and do not rename them to `.tf` without review.

## Remote state

Terraform stores state in an Azure Storage remote backend. The backend uses Azure CLI/Azure AD authentication; credentials and access keys must not be added to Terraform files.

The backend storage account should not be managed by the same state that depends on it. If that state were unavailable or removed, Terraform could lose access to the configuration needed to manage the backend itself. Manage backend infrastructure separately, if required.

## Prerequisites

- Azure CLI
- Terraform
- Access to the authorized Azure subscription

## Safe Terraform commands

Run Terraform commands from the `EduVerse-Terraform` directory. First authenticate and confirm the active subscription:

```shell
az login
az account show
```

Initialize the working directory and check configuration and plan:

```shell
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -no-color
terraform state list
```

`terraform state list` reads and lists resource addresses; it does not change state. Review the plan before any infrastructure operation.

## Production safety notes

- Always inspect the complete Terraform plan before approving infrastructure changes.
- Never run `terraform apply` or `terraform destroy` without explicit team approval.
- Never commit `.tfstate` files, `.tfvars` files, credentials, or private keys.
- Preserve `.terraform.lock.hcl` in version control.
- Do not independently manage AKS-owned resources or change the remote backend without review.

## Current verification status

- Formatting passed.
- Validation passed.
- The latest plan reported: **“No changes. Your infrastructure matches the configuration.”**
- Five existing resources are tracked in Terraform state.
