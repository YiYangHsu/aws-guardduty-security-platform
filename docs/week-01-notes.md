# Week 1 Notes

## What I Built

This week I created the foundation for the AWS GuardDuty Security Platform.

## Files Created

- Root README
- Terraform configuration folder
- Documentation folder
- Architecture notes
- Detection notes folder
- Git ignore file

## Terraform Concepts Practiced

- Terraform block
- Required providers
- AWS provider
- Variables
- Outputs
- terraform init
- terraform fmt
- terraform validate
- terraform plan

## What I Learned

Terraform needs providers to interact with cloud platforms.

The AWS provider allows Terraform to manage AWS resources.

Variables make Terraform configuration reusable.

Outputs show useful values after Terraform runs.

The Terraform workflow usually starts with writing configuration, then running init, format, validate, plan, and apply.

## Issues Encountered

### 1. Terraform Backend Cannot Use Variables
### 2. Understanding Terraform Initialization Order
### 3. Choosing an Appropriate .gitignore

### 1. Terraform Backend Cannot Use Variables
**Problem**

While configuring the remote S3 backend, I attempted to use an input variable for the AWS region:

```hcl
terraform {
  backend "s3" {
    bucket = "yang-terraform-state-20260611"
    key    = "aws-guardduty-security-platform/terraform.tfstate"
    region = var.aws_region
  }
}
```

Terraform returned the following error:

```text
Error: Variables not allowed

Variables may not be used here.
```

**Root Cause**

Terraform initializes the backend before loading variables. Since the backend is responsible for locating and reading the Terraform state file, input variables are not available during backend initialization.

**Resolution**

Replaced the variable with a literal value:

```hcl
region = "us-east-1"
```

I also learned that backend configuration can alternatively be supplied using a `backend.hcl` file or the `-backend-config` option during `terraform init`.

---

### 2. Understanding Terraform Initialization Order

**Challenge**

Initially, I assumed Terraform loaded all configuration files at once.

**What I Learned**

Terraform follows a specific initialization sequence:

1. Initialize backend
2. Connect to remote state
3. Download providers
4. Load variables
5. Validate and plan infrastructure

Understanding this order helped explain why backend configuration has different limitations than provider configuration.

---

### 3. Choosing an Appropriate .gitignore

**Challenge**

I copied the `.gitignore` from a previous project without fully understanding each entry.

**What I Learned**

I reviewed each ignored file and understood why it should or should not be committed. In particular, I learned that:

- `.terraform/` should be ignored.
- `*.tfstate` and backup state files should be ignored because they may contain sensitive information.
- `.terraform.lock.hcl` should be committed to ensure consistent provider versions across environments.

This helped me better understand Terraform project structure and version control best practices.