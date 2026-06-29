# Remote State Design

## Purpose

This project uses Amazon S3 as the Terraform remote backend.

## Why Remote State Exists

Terraform state records what Terraform manages.

Without state, Terraform would not know which real AWS resources belong to the configuration.

## Backend Architecture

```text
Terraform CLI
     ↓
S3 Backend
     ↓
Terraform State File