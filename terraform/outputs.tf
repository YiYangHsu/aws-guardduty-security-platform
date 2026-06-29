output "project_name" {
  description = "Project name used for this Terraform deployment."
  value       = var.project_name
}

output "aws_region" {
  description = "AWS region configured for this project."
  value       = var.aws_region
}

output "environment" {
  description = "Environment name for this deployment."
  value       = var.environment
}

output "name_prefix" {
  description = "Standard name prefix for project resources."
  value       = local.name_prefix
}

output "aws_account_id" {
  description = "AWS account ID Terraform is currently authenticated to."
  value       = data.aws_caller_identity.current.account_id
}

output "terraform_caller_arn" {
  description = "ARN of the IAM identity Terraform is using."
  value       = data.aws_caller_identity.current.arn
}

output "common_tags" {
  description = "Common tags applied to project resources."
  value       = local.common_tags
}