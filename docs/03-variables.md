# Phase 3 – Variables & Outputs

## What
Moved every hard-coded value (region, profile, CIDR ranges, Availability Zones)
out of the Terraform code into input variables, and added outputs that print
the IDs of the resources after `terraform apply`.

| File | Purpose |
|---|---|
| `variables.tf` | Declares the inputs: name, type, description, default, validation |
| `terraform.tfvars` | Real values – **git-ignored**, stays on my machine |
| `terraform.tfvars.example` | Sample values – committed, shows what to fill in |
| `providers.tf`, `network.tf` | Use the values via `var.<name>` |
| `outputs.tf` | Prints VPC, subnet and internet gateway IDs after apply |

## Why
- **One place to change values** – no searching through code for `"10.0.0.0/16"`.
- **Reusable** – the same code can build another environment with a different tfvars file.
- **Safe by default** – the real values file is never pushed to GitHub.
- **Fail early** – a validation rule rejects an invalid CIDR at `plan`, before anything is built.
- **Visible results** – outputs give the resource IDs without opening the AWS console.

## How

### Input variables
| Variable | Type | Default | Used in |
|---|---|---|---|
| `aws_region` | string | `us-east-1` | `providers.tf` → `region` |
| `aws_profile` | string | `terraform_dev` | `providers.tf` → `profile` |
| `vpc_cidr` | string | `10.0.0.0/16` | VPC `cidr_block` (with validation) |
| `availability_zones` | list(string) | `["us-east-1a", "us-east-1b"]` | subnets `[0]` / `[1]` |
| `public_subnet_cidrs` | list(string) | `["10.0.10.0/24", "10.0.20.0/24"]` | public subnets `[0]` / `[1]` |
| `private_subnet_cidrs` | list(string) | `["10.0.100.0/24", "10.0.200.0/24"]` | private subnets `[0]` / `[1]` |

Index `[0]` always pairs with AZ `[0]` (us-east-1a), and `[1]` with AZ `[1]` (us-east-1b).

### Validation rule
```hcl
validation {
  condition     = can(cidrhost(var.vpc_cidr, 0))
  error_message = "vpc_cidr must be a valid CIDR, e.g. 10.0.0.0/16."
}
```
`cidrhost()` only works on a real CIDR; `can()` turns success/failure into true/false.
If false, Terraform stops before building anything.

### Value precedence (last one wins)
```
default (variables.tf) → terraform.tfvars → -var on the command line
```

### Outputs
| Output | Value |
|---|---|
| `vpc_id` | ID of `custom_VPC` |
| `public_subnet_ids` | IDs of Public_Subnet1 and Public_Subnet2 |
| `private_subnet_ids` | IDs of Private_Subnet1 and Private_Subnet2 |
| `internet_gateway_id` | ID of `IGW-custom_VPC` |

### Commands
```bash
terraform fmt
terraform validate
terraform plan                       # 9 to add
aws sts get-caller-identity --profile terraform_dev
terraform apply
terraform output                     # show outputs again
terraform destroy                    # 9 destroyed
```

## Proof

**Apply with outputs** – same 9 resources as Phase 2, now built from variables:

![terraform apply showing 9 resources added and the Outputs block](images/3-07-apply-outputs.png)

**Validation working** – an invalid CIDR is rejected at plan time:

![terraform plan rejecting vpc_cidr=banana with the custom error message](images/3-08-validation-error.png)

All resources were destroyed after testing (`terraform destroy` → 9 destroyed).

## Lessons learned
- Variables declare *what* can be configured; tfvars supplies *the values*.
- Commit `terraform.tfvars.example`, never the real `terraform.tfvars`.
- `-var` on the command line overrides tfvars – useful for one-off tests.
- Validation catches bad input at `plan`, which is cheaper than a failed `apply`.
- Outputs are how other tools (and later phases) read what Terraform built.