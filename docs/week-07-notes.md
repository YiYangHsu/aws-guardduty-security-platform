# Week 7 Notes — Severity-Based Alert Routing

## Goal

Improve the GuardDuty response workflow so that alert handling depends on finding severity.

## Architecture

```text
GuardDuty Finding
        ↓
EventBridge
        ↓
Incident Response Lambda
        ↓
Severity Classification
        ↓
Low      → CloudWatch Logs only
Medium   → Standard SNS email
High     → Urgent SNS email
Critical → Urgent SNS email