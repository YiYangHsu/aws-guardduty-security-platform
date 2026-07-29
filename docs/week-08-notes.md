# Week 8 Notes — Threat Hunting and Investigation

## Goal

Build a repeatable threat-hunting and investigation workflow for GuardDuty findings.

## Architecture

```text
GuardDuty
    ↓
EventBridge
    ↓
Incident Response Lambda
    ↓
Structured CloudWatch Logs
    ↓
CloudWatch Logs Insights
    ↓
Investigation Report