# Highly Available Multi-Tier Web App on AWS with Terraform

Infrastructure as Code project that deploys an auto-scaled web tier behind an
Application Load Balancer across two Availability Zones in a custom VPC (us-east-1).

## Overview
- **Goal:** provision a highly available, auto-scaled web application using Terraform only.
- **Scope:** networking, NAT, security groups, IAM, load balancing, auto scaling.
  Database is out of scope.
- **Status:** in progress (see below)

## Architecture
_Diagram coming in Phase 9._

## Project status
- [x] Phase 0 – Secure AWS setup & repository
- [x] Phase 1 – First Terraform resource (VPC)
- [x] Phase 2 – Network (subnets, IGW, routing)
- [x] Phase 3 – Variables & outputs
- [ ] Phase 4 – NAT gateways
- [ ] Phase 5 – Security groups & IAM
- [ ] Phase 6 – Application Load Balancer
- [ ] Phase 7 – Launch template & Auto Scaling
- [ ] Phase 8 – Validation & failure testing
- [ ] Phase 9 – Documentation & improvements

## Tech stack
Terraform · AWS (VPC, EC2, ALB, Auto Scaling, IAM, SSM) · Git/GitHub

## Prerequisites
See [docs/00-setup.md](docs/00-setup.md).

## Repository structure
```
.
├── .github/
│   └── pull_request_template.md   # pre-fills PR descriptions
├── .gitignore                # keeps state, secrets and real tfvars out of Git
├── README.md
├── versions.tf               # Terraform & provider version pins
├── providers.tf              # AWS provider, region, default tags
├── variables.tf              # input variables (types, defaults, validation)
├── network.tf                # VPC, subnets, internet gateway, routing
├── outputs.tf                # values printed after apply
├── terraform.tfvars.example  # sample values – copy to terraform.tfvars
├── .terraform.lock.hcl       # exact provider version (committed)
└── docs/
    ├── 00-setup.md          # account security & tooling
    ├── 01-first-resource.md # first resource lifecycle
    ├── 02-network.md        # network layer
    ├── 03-variables.md      # variables, tfvars and outputs
    ├── decisions.md         # design decisions and trade-offs
    ├── troubleshooting.md   # errors and fixes
    └── images/              # screenshots
```

## How to deploy
```bash
# 1. Clone and enter the repo
git clone https://github.com/lawrencenkum/terraform-aws-multitier-webapp.git
cd terraform-aws-multitier-webapp

# 2. Create your own values file (git-ignored)
cp terraform.tfvars.example terraform.tfvars
# edit terraform.tfvars – set aws_profile to your AWS CLI profile

# 3. Confirm which AWS account you are using
aws sts get-caller-identity --profile <your-profile>

# 4. Deploy
terraform init
terraform plan
terraform apply

# 5. Show outputs again at any time
terraform output

# 6. Clean up (avoid charges)
terraform destroy
```

## Cost & cleanup
NAT gateways, the load balancer and public IPv4 addresses are billed hourly.
Always run `terraform destroy` after testing.

## Design decisions
See [docs/decisions.md](docs/decisions.md).

## Lessons learned
- Always read the plan summary line; `-/+` means the resource will be replaced.
- A subnet is public only because of its route to an internet gateway.
- Manual console changes (drift) are detected by `terraform plan`.
- Variables keep values in one place; real `terraform.tfvars` stays local, the `.example` file shows what to fill in.

## Author
Lawrence Nkum · [GitHub](https://github.com/lawrencenkum)