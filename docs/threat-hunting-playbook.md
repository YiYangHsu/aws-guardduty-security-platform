# GuardDuty Threat-Hunting Playbook

## Objective

Investigate GuardDuty findings using GuardDuty, CloudWatch Logs Insights, Lambda logs, SNS notifications, and Security Hub.

## Investigation Workflow

```text
Receive alert
    ↓
Record finding ID
    ↓
Review severity and finding type
    ↓
Review affected resource
    ↓
Search Lambda response logs
    ↓
Confirm notification result
    ↓
Compare Security Hub record
    ↓
Classify and document