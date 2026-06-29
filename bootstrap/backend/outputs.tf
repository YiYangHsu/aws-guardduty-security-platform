output "state_bucket_name" {
  description = "Name of the S3 bucket used for Terraform remote state."
  value       = aws_s3_bucket.terraform_state.bucket
}

output "state_bucket_region" {
  description = "Region of the S3 backend bucket."
  value       = var.aws_region
}

output "backend_key" {
  description = "Recommended state file path for the main project."
  value       = "guardduty-security-platform/${var.environment}/terraform.tfstate"
}

output "backend_config" {
  description = "Backend configuration to copy into backends/dev.s3.tfbackend."
  value       = <<EOT
bucket       = "${aws_s3_bucket.terraform_state.bucket}"
key          = "guardduty-security-platform/${var.environment}/terraform.tfstate"
region       = "${var.aws_region}"
profile      = "${var.aws_profile}"
use_lockfile = true
encrypt      = true
EOT
}