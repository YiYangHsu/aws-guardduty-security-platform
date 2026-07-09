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

resource "aws_cloudwatch_event_rule" "guardduty_findings" {
  name        = "${local.name_prefix}-guardduty-findings"
  description = "Capture GuardDuty findings and route them to SNS."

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

data "aws_iam_policy_document" "guardduty_alerts_sns_policy" {
  statement {
    sid    = "AllowEventBridgeToPublishGuardDutyFindings"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["events.amazonaws.com"]
    }

    actions = [
      "sns:Publish"
    ]

    resources = [
      aws_sns_topic.guardduty_alerts.arn
    ]

    condition {
      test     = "ArnEquals"
      variable = "aws:SourceArn"
      values = [
        aws_cloudwatch_event_rule.guardduty_findings.arn
      ]
    }
  }
}

resource "aws_sns_topic_policy" "guardduty_alerts" {
  arn    = aws_sns_topic.guardduty_alerts.arn
  policy = data.aws_iam_policy_document.guardduty_alerts_sns_policy.json
}

resource "aws_cloudwatch_event_target" "guardduty_findings_to_sns" {
  rule      = aws_cloudwatch_event_rule.guardduty_findings.name
  target_id = "SendGuardDutyFindingsToSNS"
  arn       = aws_sns_topic.guardduty_alerts.arn

  depends_on = [
    aws_sns_topic_policy.guardduty_alerts
  ]
}