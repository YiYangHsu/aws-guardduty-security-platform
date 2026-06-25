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