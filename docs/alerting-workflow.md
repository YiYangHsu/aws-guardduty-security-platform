# Alerting Workflow

## Purpose

This document explains how GuardDuty findings become email alerts.

## Alert Flow

```text
GuardDuty Finding
      ↓
EventBridge Rule
      ↓
SNS Topic
      ↓
Email Subscription
      ↓
Security Alert Email