#!/bin/bash

set -e

echo "Starting StartTech infrastructure deployment..."

cd "$(dirname "$0")/../terraform"

echo "Step 1: Initialising Terraform..."
terraform init

echo "Step 2: Formatting Terraform files..."
terraform fmt -recursive

echo "Step 3: Validating Terraform configuration..."
terraform validate

echo "Step 4: Reviewing infrastructure changes..."
terraform plan

echo "Deployment preparation completed."
echo "Review the plan carefully before running terraform apply."
