data "archive_file" "incident_response_lambda" {
  type        = "zip"
  source_dir  = "${path.module}/../lambda/incident_response"
  output_path = "${path.module}/build/incident_response.zip"
}

data "aws_iam_policy_document" "incident_response_lambda_assume_role" {
  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRole"
    ]

    principals {
      type = "Service"

      identifiers = [
        "lambda.amazonaws.com"
      ]
    }
  }
}

resource "aws_iam_role" "incident_response_lambda" {
  name               = "${var.environment}-gd-ir-lambda-role"
  assume_role_policy = data.aws_iam_policy_document.incident_response_lambda_assume_role.json

  tags = merge(
    local.common_tags,
    {
      Name = "${var.environment}-gd-ir-lambda-role"
    }
  )
}

resource "aws_iam_role_policy_attachment" "incident_response_lambda_basic" {
  role       = aws_iam_role.incident_response_lambda.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_cloudwatch_log_group" "incident_response_lambda" {
  name              = "/aws/lambda/${var.environment}-gd-incident-response"
  retention_in_days = var.lambda_log_retention_days

  tags = merge(
    local.common_tags,
    {
      Name = "${var.environment}-gd-incident-response"
    }
  )
}

resource "aws_lambda_function" "incident_response" {
  function_name = "${var.environment}-gd-incident-response"
  description   = "Processes GuardDuty findings and writes incident response triage logs."

  role    = aws_iam_role.incident_response_lambda.arn
  handler = "index.lambda_handler"
  runtime = "python3.12"

  filename         = data.archive_file.incident_response_lambda.output_path
  source_code_hash = data.archive_file.incident_response_lambda.output_base64sha256

  timeout     = 30
  memory_size = 128

  environment {
    variables = {
      PROJECT_NAME             = var.project_name
      ENVIRONMENT              = var.environment
      STANDARD_ALERT_TOPIC_ARN = aws_sns_topic.guardduty_alerts.arn
      URGENT_ALERT_TOPIC_ARN   = aws_sns_topic.guardduty_urgent_alerts.arn
    }
  }

  depends_on = [
    aws_iam_role_policy_attachment.incident_response_lambda_basic,
    aws_iam_role_policy.incident_response_lambda_sns_publish,
    aws_cloudwatch_log_group.incident_response_lambda
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-incident-response"
    }
  )
}

resource "aws_lambda_permission" "allow_eventbridge_guardduty" {
  statement_id  = "AllowExecutionFromGuardDutyEventBridge"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.incident_response.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.guardduty_findings.arn
}

resource "aws_cloudwatch_event_target" "guardduty_findings_to_lambda" {
  rule      = aws_cloudwatch_event_rule.guardduty_findings.name
  target_id = "SendGuardDutyFindingsToIncidentResponseLambda"
  arn       = aws_lambda_function.incident_response.arn

  depends_on = [
    aws_lambda_permission.allow_eventbridge_guardduty
  ]
}

data "aws_iam_policy_document" "incident_response_lambda_sns_publish" {
  statement {
    sid    = "AllowPublishingGuardDutyAlerts"
    effect = "Allow"

    actions = [
      "sns:Publish"
    ]

    resources = [
      aws_sns_topic.guardduty_alerts.arn,
      aws_sns_topic.guardduty_urgent_alerts.arn
    ]
  }
}

resource "aws_iam_role_policy" "incident_response_lambda_sns_publish" {
  name   = "${local.name_prefix}-incident-response-sns-publish"
  role   = aws_iam_role.incident_response_lambda.id
  policy = data.aws_iam_policy_document.incident_response_lambda_sns_publish.json
}