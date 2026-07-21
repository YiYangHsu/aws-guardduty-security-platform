variable "aws_region" {
  description = "AWS region where the security platform will be deployed."
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "AWS CLI profile used by Terraform."
  type        = string
  default     = "guardduty-lab"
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

  validation {
    condition     = contains(["dev", "test", "stage", "prod"], var.environment)
    error_message = "Environment must be dev, test, stage, or prod."
  }
}


variable "owner" {
  description = "Owner of the project resources."
  type        = string
  default     = "YiYangHsu"
}

variable "allowed_account_id" {
  description = "Expected AWS account ID. Leave empty to disable this safety check."
  type        = string
  default     = "472353357025"

  validation {
    condition     = var.allowed_account_id == "" || can(regex("^[0-9]{12}$", var.allowed_account_id))
    error_message = "allowed_account_id must be empty or a 12-digit AWS account ID."
  }
}

variable "alert_email" {
  description = "Email address that will receive GuardDuty alert notifications from SNS."
  type        = string
}

variable "lambda_log_retention_days" {
  description = "Number of days to retain logs for the incident response lambda."
  type        = number
  default     = 14
}