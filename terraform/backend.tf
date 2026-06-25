terraform {
  backend "s3" {
    bucket       = "yang-terraform-state-20260611"
    key          = "aws-guardduty-security-platform/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}