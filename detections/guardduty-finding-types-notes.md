# GuardDuty Finding Notes

## What Is a Finding?

A GuardDuty finding is a security notification generated when GuardDuty detects suspicious or potentially malicious activity.

## Why Findings Matter

Findings help security teams investigate possible threats.

Examples of investigation questions:

- What happened?
- Which AWS resource was involved?
- When did it happen?
- What was the severity?
- Was the activity expected or suspicious?
- What response action should be taken?

## Future Project Use

Later in this project, GuardDuty findings will be routed through EventBridge to SNS and Lambda.

Target flow:

```text
GuardDuty Finding
      ↓
EventBridge
      ↓
SNS / Lambda
      ↓
Alert / Response