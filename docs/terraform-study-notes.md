# Terraform Study Notes - Week 1

## Week 1: Terraform Foundation

### Topics Learned

* Infrastructure as Code (IaC)
* Terraform workflow (`init`, `fmt`, `validate`, `plan`)
* AWS Provider
* Remote S3 Backend
* Variables and Outputs
* Git and `.gitignore` best practices

### Key Takeaways

Terraform allows infrastructure to be managed as code instead of manually through the AWS Console. A typical workflow is:

`terraform init → terraform fmt → terraform validate → terraform plan → terraform apply`

I configured an AWS provider and an S3 remote backend to store the Terraform state securely. I also learned that `.tfstate` files should never be committed to Git, while `.terraform.lock.hcl` should be committed to ensure consistent provider versions.

One important lesson was that **Terraform backend configuration cannot use variables**. I initially tried `region = var.aws_region`, but Terraform returned **"Variables not allowed."** I learned this is because the backend is initialized before Terraform loads variables.

### Certification Focus

* Understand the Terraform workflow.
* Explain the purpose of providers, backends, variables, and outputs.
* Know why remote state and state locking are important.

## Week 3 Terraform Study Notes

### Resource

A Terraform resource creates, updates, or deletes infrastructure.

Example:

```hcl
resource "aws_guardduty_detector" "main" {
  enable = true
}