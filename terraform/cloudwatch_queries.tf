locals {
  guardduty_hunting_queries = {
    latest_findings = {
      name = "GuardDuty/01-Latest-Findings"

      query_string = <<-QUERY
        fields @timestamp, finding_id, severity_label, severity, finding_type, finding_title, resource_type, response_action
        | filter event_type = "GUARDDUTY_FINDING_SUMMARY"
        | sort @timestamp desc
        | limit 50
      QUERY
    }

    high_critical_findings = {
      name = "GuardDuty/02-High-Critical-Findings"

      query_string = <<-QUERY
        fields @timestamp, finding_id, severity_label, severity, finding_type, finding_title, resource_type, response_action
        | filter event_type = "GUARDDUTY_FINDING_SUMMARY" and severity >= 7
        | sort @timestamp desc
        | limit 50
      QUERY
    }

    findings_by_severity = {
      name = "GuardDuty/03-Findings-By-Severity"

      query_string = <<-QUERY
        filter event_type = "GUARDDUTY_FINDING_SUMMARY"
        | stats count(*) as finding_count by severity_label
        | sort finding_count desc
      QUERY
    }

    findings_by_type = {
      name = "GuardDuty/04-Findings-By-Type"

      query_string = <<-QUERY
        filter event_type = "GUARDDUTY_FINDING_SUMMARY"
        | stats count(*) as finding_count by finding_type
        | sort finding_count desc
        | limit 20
      QUERY
    }

    notification_failures = {
      name = "GuardDuty/05-Notification-Failures"

      query_string = <<-QUERY
        fields @timestamp, finding_id, severity_label, response_action, error, lambda_request_id
        | filter event_type = "SNS_NOTIFICATION_FAILED"
        | sort @timestamp desc
        | limit 50
      QUERY
    }

    finding_timeline = {
      name = "GuardDuty/06-Finding-Timeline-Template"

      query_string = <<-QUERY
        fields @timestamp, event_type, finding_id, severity_label, response_action, sns_message_id, error, @message
        | filter finding_id = "REPLACE_WITH_FINDING_ID"
        | sort @timestamp asc
        | limit 100
      QUERY
    }
  }
}

resource "aws_cloudwatch_query_definition" "guardduty_hunting" {
  for_each = local.guardduty_hunting_queries

  name = each.value.name

  log_group_names = [
    aws_cloudwatch_log_group.incident_response_lambda.name
  ]

  query_string = trimspace(each.value.query_string)
}