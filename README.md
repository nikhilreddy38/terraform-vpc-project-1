# AWS VPC Infrastructure using Terraform Modules

## Project Overview

This project creates AWS VPC infrastructure using Terraform modules.
It supports separate QA and Production environments.

## Architecture

- AWS VPC
- Internet Gateway
- Public Subnet
- Private Subnet
- NAT Gateway
- Elastic IP
- Public Route Table
- Private Route Table
- Security Group

## Project Structure

terraform-vpc-project/
|
|-- bootstrap/
|   |-- main.tf
|   |-- provider.tf
|   |-- variables.tf
|   |-- outputs.tf
|   |-- versions.tf
|
|-- environments/
|   |-- production/
|   |-- qa/
|
|-- modules/
|   |-- vpc/
|       |-- internet-gateway/
|       |-- public-subnet/
|       |-- private-subnet/
|       |-- nat-gateway/
|       |-- public-route-table/
|       |-- private-route-table/
|       |-- security-group/

## Technologies Used

- AWS
- Terraform
- Terraform Modules
- Amazon S3 Remote Backend
- S3 Native State Locking
- Git
- GitHub

## Backend Configuration

Terraform state is stored remotely in Amazon S3.

QA State:
qa/terraform.tfstate

Production State:
production/terraform.tfstate

State locking:
use_lockfile = true

S3 bucket versioning is enabled.

## Deployment Steps

1. Configure AWS CLI credentials.
2. Initialize and apply the bootstrap configuration.
3. Initialize the required environment.
4. Validate Terraform configuration.
5. Generate Terraform execution plan.
6. Apply infrastructure.
7. Verify AWS resources.

## Cleanup

Run terraform destroy from the required environment directory.

## Security

- Terraform state files are excluded from Git.
- Sensitive variable files are excluded from Git.
- SSH access is restricted to an approved IP address.
