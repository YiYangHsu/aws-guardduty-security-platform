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

## Week 7 Alerting Architecture

GuardDuty Finding
      ↓
EventBridge
      ↓
Incident Response Lambda
      ↓
Severity-Based Decision
      ↓
Standard SNS or Urgent SNS
      ↓
Email