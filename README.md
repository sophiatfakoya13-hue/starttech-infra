
# StartTech Infrastructure

This repository contains the Terraform configuration for deploying the StartTech application infrastructure on Amazon Web Services (AWS).

## Architecture

The infrastructure is designed around the following AWS services:

- Amazon VPC for network isolation.
- Public and private subnets across two Availability Zones.
- Internet Gateway and NAT Gateway for network connectivity.
- Amazon EKS for container orchestration.
- Amazon S3 for private frontend hosting.
- Amazon ECR for backend Docker image storage.
- Amazon ElastiCache for Redis.
- Amazon CloudFront for content delivery.

## Project Structure

```text
starttech-infra/
├── .github/
│   └── workflows/
│       └── infrastructure-deploy.yml
├── terraform/
│   ├── modules/
│   │   ├── networking/
│   │   ├── eks/
│   │   ├── storage/
│   │   ├── cdn/
│   │   └── database/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
├── scripts/
│   └── deploy-infrastructure.sh
└── README.md
```

## Prerequisites

- AWS account
- AWS CLI
- Terraform
- Git

## Deployment

Navigate to the Terraform directory:

```bash
cd terraform
```

Initialise Terraform:

```bash
terraform init
```

Format and validate the configuration:

```bash
terraform fmt -recursive
terraform validate
```

Review the proposed infrastructure changes:

```bash
terraform plan
```

Review the plan carefully before applying any changes.

## AWS Region

The infrastructure is configured for `eu-west-1` (Ireland).

## Security

- Private S3 bucket with public access blocked.
- Redis deployed in private subnets.
- Redis access restricted to the EKS worker security group.
- CloudFront Origin Access Control for private S3 access.

## Author

Sophiat Fakoya
