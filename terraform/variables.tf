variable "aws_region" {
  description = "AWS region where the security platform will be deployed."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name of the project used for tagging and naming resources."
  type        = string
  default     = "aws-guardduty-security-platform"
}

variable "environment" {
  description = "Environment name for this deployment."
  type        = string
  default     = "dev"
}