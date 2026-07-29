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

output "guardduty_detector_id" {
  description = "GuardDuty detector ID"
  value       = aws_guardduty_detector.main.id
}

output "guardduty_status" {
  description = "Guardduty enabled status"
  value       = aws_guardduty_detector.main.enable
}

output "securityhub_account_id" {
  description = "AWS account ID where Security Hub is enabled."
  value       = aws_securityhub_account.main.id
}

output "securityhub_enabled" {
  description = "Indicates that Security Hub is managed by Terraform."
  value       = true
}

output "guardduty_alert_sns_topic_arn" {
  description = "SNS topic ARN for GuardDuty alert notifications."
  value       = aws_sns_topic.guardduty_alerts.arn
}

output "guardduty_eventbridge_rule_name" {
  description = "EventBridge rule name that captures GuardDuty findings."
  value       = aws_cloudwatch_event_rule.guardduty_findings.name
}

output "guardduty_alert_email_subscription" {
  description = "Email endpoint configured for GuardDuty alerts."
  value       = var.alert_email
  sensitive   = true
}

output "incident_response_lambda_name" {
  description = "Name of the incident response Lambda function."
  value       = aws_lambda_function.incident_response.function_name
}

output "incident_response_lambda_arn" {
  description = "ARN of the incident response Lambda function."
  value       = aws_lambda_function.incident_response.arn
}

output "incident_response_log_group_name" {
  description = "CloudWatch log group for the incident response Lambda."
  value       = aws_cloudwatch_log_group.incident_response_lambda.name
}

output "guardduty_urgent_sns_topic_arn" {
  description = "SNS topic ARN for high and critical GuardDuty alerts."
  value       = aws_sns_topic.guardduty_urgent_alerts.arn
}

output "guardduty_severity_routing" {
  description = "Summary of the GuardDuty severity routing workflow."

  value = {
    low      = "CloudWatch Logs only"
    medium   = "Standard SNS email"
    high     = "Urgent SNS email"
    critical = "Urgent SNS email"
  }
}

output "guardduty_hunting_query_names" {
  description = "CloudWatch Logs Insights queries for GuardDuty investigations."

  value = sort([
    for query in aws_cloudwatch_query_definition.guardduty_hunting :
    query.name
  ])
}