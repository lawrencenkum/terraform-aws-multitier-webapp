# Phase 2 – Network

Built the network layer of brief Task 1: an internet gateway, two public and two
private subnets across two Availability Zones, and a public route table.

## 2.1 Organise code by topic

**What:** Renamed `main.tf` to `network.tf`.
**Why:** The project will grow to ~30 resources; grouping by topic keeps it readable.
**Proof:** `terraform plan` was unchanged by the rename.
**Lesson:** Terraform reads all `.tf` files in a folder as one configuration;
file names are for humans, resource addresses are what matter.

## 2.2 Internet gateway, subnets and public route table

**What:** Created `IGW-custom_VPC`, four subnets and `Public_RT` with a default
route to the internet gateway, associated with both public subnets.

| Subnet | AZ | CIDR | Public IP on launch |
|--------|----|------|---------------------|
| Public_Subnet1 | us-east-1a | 10.0.10.0/24 | yes |
| Public_Subnet2 | us-east-1b | 10.0.20.0/24 | yes |
| Private_Subnet1 | us-east-1a | 10.0.100.0/24 | no |
| Private_Subnet2 | us-east-1b | 10.0.200.0/24 | no |

**Why:** Two AZs provide high availability. A subnet is public only because its
route table sends `0.0.0.0/0` to the internet gateway; the private subnets have
no such route yet (NAT follows in Phase 4).

**How:** Resources reference each other, e.g. `vpc_id = aws_vpc.custom_VPC.id`,
so Terraform derives the creation order automatically.

**Proof:**
```text
Plan: 9 to add, 0 to change, 0 to destroy.
aws_vpc.custom_VPC: Creation complete after 3s [id=vpc-0b660f29e82828e03]
aws_internet_gateway.igw: Creation complete after 2s [id=igw-0055ed0e10cf55bd0]
aws_route_table.public_rt: Creation complete after 1s [id=rtb-024b0d9bf37860a43]
aws_route_table_association.public_subnet1: Creation complete after 0s
Apply complete! Resources: 9 added, 0 changed, 0 destroyed.
```

![VPC](images/2-08-vpc.png)
![Internet gateway](images/2-08-igw.png)
![Subnets](images/2-08-subnets.png)
![Public route table](images/2-08-public-rt-routes.png)

**Lesson:** The apply output confirmed the dependency order: VPC first, then the
subnets and internet gateway in parallel, then the route table (it needs the
gateway), and the associations last (they need both a subnet and the table).
`map_public_ip_on_launch` defaults to `false`, so it is set only on the public
subnets. AWS adds the `local` route to every route table automatically, so it
is not declared in code.