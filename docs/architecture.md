# Architecture Notes

## Project Name

AWS GuardDuty Security Platform

## Architecture Goal

The goal of this project is to build a cloud-native security monitoring platform that can detect suspicious AWS activity, send alerts, and trigger automated incident response workflows.

## Final Target Architecture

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