# Standard alert topic.
# Medium-severity GuardDuty findings will be sent here by Lambda.
resource "aws_sns_topic" "guardduty_alerts" {
  name = "${local.name_prefix}-guardduty-alerts"

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-guardduty-alerts"
    }
  )
}

resource "aws_sns_topic_subscription" "guardduty_email" {
  topic_arn = aws_sns_topic.guardduty_alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

# Urgent alert topic.
# High and critical GuardDuty findings will be sent here by Lambda.

resource "aws_sns_topic" "guardduty_urgent_alerts" {
  name = "${local.name_prefix}-guardduty-urgent-alerts"

  tags = merge(
    local.common_tags,
    {
      Name      = "${local.name_prefix}-guardduty-urgent-alerts"
      AlertType = "urgent"
    }
  )
}

resource "aws_sns_topic_subscription" "guardduty_urgent_email" {
  topic_arn = aws_sns_topic.guardduty_urgent_alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

# This rule receives every GuardDuty finding.
# Lambda will decide what response is required.

resource "aws_cloudwatch_event_rule" "guardduty_findings" {
  name        = "${local.name_prefix}-guardduty-findings"
  description = "Send all GuardDuty findings to the incident response Lambda."

  event_pattern = jsonencode({
    source        = ["aws.guardduty"]
    "detail-type" = ["GuardDuty Finding"]
  })

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-guardduty-findings"
    }
  )
}

