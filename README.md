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

## Week 3 Progress

Completed:

- Enabled Amazon GuardDuty using Terraform
- Added GuardDuty detector resource
- Added Terraform outputs for GuardDuty
- Verified GuardDuty with Terraform output
- Verified GuardDuty with AWS CLI
- Verified GuardDuty in the AWS Console
- Documented GuardDuty purpose and architecture role

Current architecture:

```text
AWS Account
     ↓
GuardDuty

## Week 4 Progress

Completed:

- Enabled AWS Security Hub with Terraform
- Connected GuardDuty findings to Security Hub
- Added Security Hub Terraform outputs
- Verified Security Hub from AWS CLI
- Verified Security Hub from AWS Console
- Optionally generated a GuardDuty sample finding for validation

Current architecture:

```text
AWS Account
     ↓
GuardDuty
     ↓
Security Hub

## Week 5 Progress

Completed:

- Created SNS topic for GuardDuty alerts
- Added email subscription for notifications
- Created EventBridge rule for GuardDuty findings
- Connected EventBridge rule to SNS topic
- Added SNS topic policy for EventBridge publishing
- Tested SNS email delivery
- Generated GuardDuty sample finding
- Validated GuardDuty alert pipeline

Current architecture:

```text
GuardDuty Finding
      ↓
EventBridge
      ↓
SNS
      ↓
Email Alert

## Week 6 Progress

Completed:

- Added incident response Lambda function
- Created Lambda IAM execution role
- Added CloudWatch Logs permissions
- Created Lambda CloudWatch log group
- Connected EventBridge GuardDuty rule to Lambda
- Added Lambda invoke permission for EventBridge
- Tested Lambda manually
- Generated GuardDuty sample finding
- Verified Lambda processing in CloudWatch Logs

Current architecture:

```text
GuardDuty Finding
      ↓
EventBridge Rule
      ↓
┌───────────────┬────────────────────┐
│               │                    │
SNS Email       Incident Response Lambda
│               │                    │
Email Alert     CloudWatch Logs

## Week 7 Progress

Completed:

- Refactored GuardDuty alert routing
- Removed direct EventBridge-to-SNS delivery
- Added an urgent SNS notification topic
- Gave Lambda least-privilege SNS publish permission
- Added GuardDuty severity classification
- Added readable SNS alert messages
- Added low, medium, high, and critical test events
- Validated standard and urgent notification paths

Current architecture:

```text
GuardDuty
   ├── Security Hub
   │
   └── EventBridge
           ↓
       Incident Response Lambda
           ↓
       Severity Classification
           ↓
       ┌────────────┬──────────────┬─────────────────┐
       │ Low        │ Medium       │ High/Critical   │
       │ Logs only  │ Standard SNS │ Urgent SNS      │
       └────────────┴──────────────┴─────────────────┘

## Week 8 Progress

Completed:

- Converted incident response logs to structured JSON
- Added Terraform-managed CloudWatch Logs Insights queries
- Added queries for finding severity, type, and timeline analysis
- Added notification failure hunting
- Investigated a GuardDuty sample finding
- Compared GuardDuty, Lambda, and Security Hub evidence
- Created a threat-hunting playbook
- Created a sample investigation report

Current investigation architecture:

```text
GuardDuty Finding
      ↓
EventBridge
      ↓
Incident Response Lambda
      ↓
Structured CloudWatch Logs
      ↓
Logs Insights Queries
      ↓
Threat Hunt
      ↓
Investigation Report