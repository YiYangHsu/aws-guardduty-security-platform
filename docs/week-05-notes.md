# Week 5 Notes — GuardDuty Alerting with EventBridge and SNS

## Goal

Create an alerting pipeline for GuardDuty findings.

## Architecture

```text
GuardDuty Finding
      ↓
EventBridge Rule
      ↓
SNS Topic
      ↓
Email Alert