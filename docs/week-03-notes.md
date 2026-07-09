# Week 3

## Goal

Enable Amazon GuardDuty using Terraform.

## What I Built

- GuardDuty detector
- Terraform outputs
- AWS verification

## What I Learned

GuardDuty is a managed threat detection service.

It continuously analyzes AWS activity.

GuardDuty creates findings.

GuardDuty does not automatically block attacks.

## Verification

Terraform Apply: Success

AWS Console: Enabled

AWS CLI: Detector listed
## Architecture

```text
AWS Account
     ↓
GuardDuty