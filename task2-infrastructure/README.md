# Task 2 — Modular AWS Infrastructure Using Terraform

## Objective

Provision reusable AWS infrastructure using Terraform modules, variables, loops and S3 remote state management.

## Architecture

```mermaid
flowchart TD
    LOCAL[Ubuntu VM - Terraform] --> S3[S3 Remote State]
    LOCAL -->|SSH| IGW[Internet Gateway]

    subgraph AWS[AWS Singapore]
        subgraph VPC[Custom VPC - 10.0.0.0/16]
            IGW --> PRT[Public Route Table]
            subgraph PUBLIC[Public Subnet - 10.0.1.0/24]
                PRT --> PUB[Public EC2]
            end
            subgraph PRIVATE[Private Subnet - 10.0.2.0/24]
                PRIV[Private EC2]
            end
            PUB -->|SSH ProxyJump| PRIV
        end
    end
```

## Technologies

- Terraform
- AWS EC2
- Amazon VPC
- Amazon S3
- Amazon Linux 2023
- SSH
- Git and GitHub

## Infrastructure Configuration

| Component | Configuration |
|---|---|
| Region | ap-southeast-1 |
| VPC | 10.0.0.0/16 |
| Public subnet | 10.0.1.0/24 |
| Private subnet | 10.0.2.0/24 |
| Instance type | t3.micro |
| Remote backend | Amazon S3 |
| State locking | Native S3 locking |

## Module Descriptions

### Network Module

Creates the VPC, public and private subnets, Internet Gateway, route tables and route table associations.

Uses for_each for reusable subnet creation.

### Security Module

Creates public and private security groups. Public SSH access is restricted to an authorized IP address, while private SSH access is restricted to the public security group.

### Compute Module

Retrieves an Amazon Linux 2023 AMI, registers an SSH key pair and provisions public and private EC2 instances using count.

### Bootstrap

Creates an encrypted, versioned S3 bucket with public access blocked for Terraform remote state management.

## Deployment

Initialize and apply the bootstrap configuration:

```bash
cd bootstrap
terraform init
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
cd ..
```

Configure backend.hcl with the created bucket name.

Copy terraform.tfvars.example to terraform.tfvars and update the required values.

```bash
terraform init -backend-config=backend.hcl
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

## Validation

```bash
terraform output
terraform state list
terraform plan
```

Verify the public instance using SSH and the private instance using SSH ProxyJump.

## Terraform Concepts Demonstrated

- Infrastructure as Code
- Providers and data sources
- Input variables
- Local values
- Output values
- Reusable modules
- count and for_each
- Implicit and explicit dependencies
- Remote state
- State locking
- State management
- Infrastructure scaling

## Security

- Restricted SSH access
- Private instance without public IP
- Encrypted EBS volumes
- IMDSv2 enforcement
- Encrypted S3 state
- S3 versioning
- S3 public access blocking
- No credentials or private keys committed to GitHub

## Cleanup

Review the destruction plan before removing infrastructure:

```bash
terraform plan -destroy
terraform destroy
```

The S3 bootstrap bucket is managed separately and protected against accidental deletion.

## Author

Gajulapalli Sai Lakshmi
