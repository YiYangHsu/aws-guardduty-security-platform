# Terraform Configuration

This folder contains the Terraform code for the AWS GuardDuty Security Platform.

## Week 1 Status

Current Terraform configuration includes:

- Terraform version constraint
- AWS provider configuration
- Input variables
- Basic outputs
- Project tagging strategy

No AWS security resources are deployed yet.

## Terraform Workflow

Basic workflow:

```bash
terraform init     #initializes the working directory and installs the required provider plugins
terraform fmt      #format to standard style
terraform validate #syntax and arguments are valid
terraform plan