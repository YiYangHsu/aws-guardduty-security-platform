# AWS Account Security Foundation

## Security Checklist

- Root account is not used for Terraform
- MFA is enabled where possible
- AWS CLI named profile is used
- Access keys are not committed to Git
- terraform.tfvars is not committed to Git
- terraform.tfstate is not committed to Git
- allowed_account_id is configured
- Remote state bucket is encrypted
- Remote state bucket blocks public access
- Remote state bucket has versioning enabled

## AWS Profile

Project profile:

```text
guardduty-lab