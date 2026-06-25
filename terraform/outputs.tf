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