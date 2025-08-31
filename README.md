# AWS VPC Infrastructure

Terraform configuration for creating a VPC with multiple subnets on AWS.

## Architecture

This project creates:
- **VPC**: 10.0.0.0/16 CIDR block
- **Secure Subnet**: 10.0.1.0/24
- **Private Subnet**: 10.0.2.0/24  
- **Public Subnet**: 10.0.3.0/24

## Prerequisites

- AWS CLI configured
- Terraform >= 0.14
- AWS provider ~> 4.0

## Usage

1. **Initialize Terraform**
   ```bash
   terraform init
   ```

2. **Plan deployment**
   ```bash
   terraform plan -var-file="infra.tfvars"
   ```

3. **Apply configuration**
   ```bash
   terraform apply -var-file="infra.tfvars"
   ```

## Variables

| Name | Description | Default |
|------|-------------|---------|
| vpc_name | The name of the VPC | main-yogesh-vpc |

## Outputs

- `vpc_id`: ID of the created VPC
- `subnet_ids`: List of all subnet IDs

## Files

- `main.tf`: Core infrastructure resources
- `variables.tf`: Input variables
- `outputs.tf`: Output values
- `provider.tf`: AWS provider configuration
- `infra.tfvars`: Variable values (not tracked in git)