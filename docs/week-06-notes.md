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

