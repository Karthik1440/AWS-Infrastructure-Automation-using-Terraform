# AWS Infrastructure Automation using Terraform

## Project Overview

This project demonstrates Infrastructure as Code (IaC) by provisioning and managing AWS infrastructure using Terraform.

The infrastructure includes a custom VPC, public and private subnets, networking, security groups, IAM roles, and a private EC2 instance. It also demonstrates secure server access using AWS Systems Manager Session Manager and Nginx installation.

## Architecture

```mermaid
flowchart TD
    A[Internet] --> B[Application Load Balancer]
    B --> C[Private EC2 Instance]
    C --> D[Nginx Web Server]
    C --> E[NAT Gateway]
    E --> F[Internet Gateway]
    G[AWS Systems Manager] -.-> C
    H[Terraform] --> I[S3 Remote State]
```

**Note:** The ALB configuration was created in Terraform but was not confirmed deployed.

## AWS Services Used

- Amazon VPC
- Public and Private Subnets
- Internet Gateway
- NAT Gateway
- Elastic IP
- Security Groups
- Amazon EC2
- AWS IAM
- AWS Systems Manager Session Manager
- Amazon S3
- Application Load Balancer configuration

## Technologies

- Terraform
- AWS CLI
- Git and GitHub
- Linux (Amazon Linux 2023)
- Nginx
- Git Bash

## Infrastructure Configuration

| Component | Configuration |
|---|---|
| AWS Region | ap-south-1 (Mumbai) |
| VPC CIDR | 10.0.0.0/16 |
| Public Subnets | 2 |
| Private Subnets | 2 |
| NAT Gateways | 1 |
| EC2 Instance | t3.micro |
| Operating System | Amazon Linux 2023 |
| Web Server | Nginx |
| Terraform State | S3 Remote Backend |

## Implementation

1. Configured Terraform and AWS CLI.
2. Created an S3 bucket for remote Terraform state with versioning and encryption.
3. Provisioned a VPC with public and private subnets across two availability zones.
4. Configured Internet Gateway, NAT Gateway and route tables.
5. Created separate security groups for the load balancer and application.
6. Created an IAM role and instance profile with Systems Manager permissions.
7. Deployed a private EC2 instance without a public IP address.
8. Connected to EC2 securely using AWS Systems Manager Session Manager.
9. Installed and configured Nginx.
10. Tested the web server using `curl http://localhost`.
11. Created Terraform configuration for an Application Load Balancer and target group.

## Security Practices

- Private EC2 instance without a public IP.
- No inbound SSH access required.
- Secure access through Systems Manager.
- IAM role attached using an EC2 instance profile.
- IMDSv2 required for instance metadata.
- Encrypted EBS root volume.
- Remote Terraform state stored in S3.

## Terraform Commands

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
terraform output
terraform destroy
```

## Cleanup

Practice infrastructure was destroyed using `terraform destroy` after testing. The S3 remote state bucket was retained for future use.

## Learning Outcomes

- Understanding AWS networking and VPC architecture.
- Infrastructure provisioning using Terraform modules.
- Managing remote Terraform state.
- IAM roles and permissions.
- Secure private EC2 access using SSM.
- Linux server administration.
- Nginx installation and testing.
- Infrastructure cleanup and cost awareness.

## Author

Karthik P  
