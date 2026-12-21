# Terraform AWS Infrastructure Assignments

## Overview

This repository contains practical Terraform assignments demonstrating Infrastructure as Code (IaC), AWS resource provisioning, reusable infrastructure, Terraform modules and remote state management.

## Task 1: Amazon Linux EC2 Deployment

### Objective

Deploy an Amazon Linux 2023 EC2 instance using Terraform and verify SSH connectivity.

### Architecture

```mermaid
flowchart TD
    A[Ubuntu VirtualBox VM] -->|SSH Port 22| B[Internet Gateway]
    subgraph AWS
        B --> C[Existing VPC]
        C --> D[Public Subnet]
        D --> E[Security Group]
        E --> F[Amazon Linux 2023 EC2]
    end
```

### Technologies Used

- Terraform
- AWS EC2
- Amazon Linux 2023
- AWS VPC
- AWS Security Groups
- SSH
- Ubuntu
- Git and GitHub

### Infrastructure Configuration

- Region: ap-south-1
- Instance type: t3.micro
- Operating system: Amazon Linux 2023
- AMI selection: Dynamic lookup using AWS AMI data source
- Networking: Existing VPC and public subnet
- SSH access: Restricted to authorized IP address
- Storage: Encrypted GP3 EBS volume
- Instance metadata: IMDSv2

### Prerequisites

- Terraform installed
- Authorized AWS credentials
- Existing VPC and public subnet
- SSH key pair

### Deployment Steps

```bash
cd task1-ec2

cp terraform.tfvars.example terraform.tfvars

# Update terraform.tfvars with appropriate values

terraform init
terraform fmt
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

### SSH Verification

```bash
ssh -i ~/.ssh/terraform-key ec2-user@$(terraform output -raw public_ip)
```

Execute the following commands after connecting:

```bash
whoami
hostname
cat /etc/os-release
```

### Terraform State Verification

```bash
terraform state list
terraform output
terraform plan
```

### Challenges and Solutions

| Challenge | Solution |
|---|---|
| Provider plugin startup timeout | Troubleshot the Terraform execution environment |
| Default VPC unavailable | Configured an existing VPC and public subnet |
| SSM GetParameter permission denied | Used the AWS AMI data source |
| VPC quota exceeded | Reused existing networking infrastructure |

### Security Practices

- Restricted SSH access using security groups.
- Excluded AWS credentials and SSH private keys from Git.
- Excluded Terraform state files and execution plans.
- Enabled EBS encryption.
- Enforced IMDSv2.

### Result

Successfully provisioned an Amazon Linux 2023 EC2 instance using Terraform and verified SSH connectivity, hostname, username and operating system details.

### Cleanup

```bash
terraform destroy
```

## Task 2: Modular AWS Infrastructure

Planned implementation:

- Custom VPC
- Public and private subnets
- Internet Gateway
- Route tables
- Security groups
- EC2 instances
- Reusable variables and loops
- Terraform modules
- S3 backend
- Remote state management
- State locking

Status: Pending

## Author

Gajulapalli Sai Lakshmi
