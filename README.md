# pov-terraform-module-vibcode

Terraform module that provisions a complete AWS network infrastructure with two EC2 services: a public-facing Dashboard and a private Counting service.

## Architecture

```
Internet
    |
    v
Internet Gateway
    |
    v
┌─────────────────────────────────────────────┐
│              VPC (10.0.0.0/16)              │
│                                             │
│  Public Subnet (10.0.1.0/24)               │
│  ┌─────────────────────────────────────┐   │
│  │  Dashboard (EC2 t3.micro)           │   │
│  │  Public IP | SG: HTTP/HTTPS/SSH     │   │
│  └─────────────────────────────────────┘   │
│                                             │
│  NAT Gateway (+ Elastic IP)                │
│                                             │
│  Private Subnet (10.0.11.0/24)             │
│  ┌─────────────────────────────────────┐   │
│  │  Counting Service (EC2 t3.micro)    │   │
│  │  Private IP only | SG: from public  │   │
│  └─────────────────────────────────────┘   │
└─────────────────────────────────────────────┘
```

**Region:** ap-northeast-1 (Tokyo) by default

## Prerequisites

- Terraform >= 1.0
- AWS credentials configured
- SSH public key at `~/.ssh/ee-keypair.pub`

## Usage

```hcl
terraform init
terraform plan
terraform apply
```

## Inputs

| Variable | Type | Default | Description |
|----------|------|---------|-------------|
| `aws_region` | string | `ap-northeast-1` | AWS region to deploy into |
| `vpc_cidr` | string | `10.0.0.0/16` | CIDR block for the VPC |
| `public_subnet_cidrs` | list(string) | `["10.0.1.0/24"]` | Public subnet CIDR blocks |
| `private_subnet_cidrs` | list(string) | `["10.0.11.0/24"]` | Private subnet CIDR blocks |
| `availability_zones` | list(string) | `["ap-northeast-1a"]` | Availability zones to use |
| `name` | string | `main` | Prefix for all resource names |
| `instance_type` | string | `t3.micro` | EC2 instance type |

## Outputs

| Output | Description |
|--------|-------------|
| `vpc_id` | ID of the created VPC |
| `public_subnet_ids` | List of public subnet IDs |
| `private_subnet_ids` | List of private subnet IDs |
| `nat_gateway_id` | ID of the NAT gateway |
| `public_security_group_id` | ID of the public security group |
| `private_security_group_id` | ID of the private security group |
| `dashboard_instance_id` | EC2 instance ID of the Dashboard service |
| `dashboard_public_ip` | Public IP address of the Dashboard service |
| `counting_instance_id` | EC2 instance ID of the Counting service |
| `counting_private_ip` | Private IP address of the Counting service |

## Resources Created

- VPC with DNS support
- Public and private subnets (count-based, supports multi-AZ)
- Internet Gateway
- NAT Gateway with Elastic IP
- Route tables and associations
- Security groups (public: HTTP/HTTPS/SSH; private: inbound from public SG only)
- EC2 key pair (from `~/.ssh/ee-keypair.pub`)
- 2x EC2 instances running Ubuntu 24.04 LTS (latest AMI auto-resolved)

## Security Notes

- The public security group allows SSH from `0.0.0.0/0` — restrict this to your IP in production
- The private subnet is not directly reachable from the internet; only accessible from instances in the public security group
- Both instances use the same SSH key pair
