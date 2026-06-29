# AWS GuardDuty Security Platform

## Project Overview

This project builds a cloud-native security monitoring platform using AWS and Terraform.

The goal is to detect, route, investigate, and respond to AWS security findings using managed security services and automation.

## Target Architecture

```text
AWS Account
   ↓
CloudTrail
   ↓
GuardDuty
   ↓
Security Hub
   ↓
EventBridge
   ↓
SNS
   ↓
Email Alert

EventBridge
   ↓
Incident Response Lambda
   ↓
CloudWatch Logs

## Week 2 Progress

Completed:

- Configured AWS CLI project profile
- Created Terraform backend bootstrap configuration
- Created encrypted and versioned S3 bucket for remote Terraform state
- Enabled S3 backend locking with use_lockfile
- Added Terraform backend partial configuration
- Added AWS caller identity validation
- Added allowed AWS account ID guardrail
- Added common tagging strategy
- Documented remote state and account security foundation

Current architecture status:

```text
Terraform CLI
      ↓
AWS Provider
      ↓
AWS Account Identity Check
      ↓
S3 Remote State Backend