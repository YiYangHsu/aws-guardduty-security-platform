# Week 2 Notes

## Goal

Set up AWS provider access, Terraform remote state, and account safety guardrails.

## What I Built

- AWS CLI named profile
- Terraform backend bootstrap configuration
- S3 bucket for remote Terraform state
- S3 state locking with use_lockfile
- Main Terraform backend configuration
- AWS account identity data source
- Account ID safety check
- Common tagging strategy

## Terraform Concepts Practiced

- Provider configuration
- Required providers
- Input variables
- Variable validation
- Locals
- Data sources
- Outputs
- Remote backend
- State locking
- terraform init with backend config
- terraform state list
- terraform output

## Why Remote State Matters

Terraform state tracks the relationship between Terraform code and real cloud resources.

Local state is okay for very small labs, but remote state is closer to real team workflows.

## Week 2 Result

Terraform is now connected to AWS and using remote state in S3.