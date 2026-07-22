# Week 6 Notes — Incident Response Lambda

## Goal

Add an incident response Lambda function that receives GuardDuty findings from EventBridge and writes investigation details to CloudWatch Logs.

## Architecture

```text
GuardDuty Finding
      ↓
EventBridge Rule
      ↓
Lambda
      ↓
CloudWatch Logs

## Week 7 Update

The incident response Lambda now performs four actions:

1. Parse the GuardDuty finding
2. Classify the severity
3. Select the response workflow
4. Publish a formatted alert when required

Low findings are logged only.

Medium findings use the standard SNS topic.

High and critical findings use the urgent SNS topic.

