import json
import os
from datetime import datetime, timezone

import boto3
from botocore.exceptions import BotoCoreError, ClientError
# AWS Lambda's Python runtime includes Boto3.
# This client allows the function to publish messages to SNS.

sns = boto3.client("sns")

def get_nested_value(data, keys, default="unknown"):
    current = data

    for key in keys:
        if isinstance(current, dict) and key in current:
            current = current[key]
        else:
            return default

    return current

def parse_severity(value):
    try:
        return float(value)
    except (TypeError, ValueError):
        return 0.0


def classify_severity(severity):
    """
    Convert the numeric GuardDuty severity into a label.
    """
    if severity >= 9.0:
        return "CRITICAL"

    if severity >= 7.0:
        return "HIGH"

    if severity >= 4.0:
        return "MEDIUM"

    return "LOW"

def choose_response(severity_label):
    """
    Decide which response to perform.

    LOW:
        CloudWatch Logs only

    MEDIUM:
        Standard SNS email

    HIGH or CRITICAL:
        Urgent SNS email
    """
    if severity_label == "CRITICAL":
        return (
            "critical_escalation",
            os.environ.get("URGENT_ALERT_TOPIC_ARN"),
        )

    if severity_label == "HIGH":
        return (
            "urgent_alert",
            os.environ.get("URGENT_ALERT_TOPIC_ARN"),
        )

    if severity_label == "MEDIUM":
        return (
            "standard_alert",
            os.environ.get("STANDARD_ALERT_TOPIC_ARN"),
        )

    return ("log_only", None)

def publish_alert(topic_arn, finding_summary):
    """
    Publish a readable GuardDuty alert to an SNS topic.
    """
    subject = (
        f"[{finding_summary['severity_label']}] "
        f"GuardDuty - {finding_summary['finding_type']}"
    )

    message = json.dumps(
        finding_summary,
        indent=2,
        default=str,
    )

    response = sns.publish(
        TopicArn=topic_arn,
        Subject=subject[:100],
        Message=message,
    )

    return response.get("MessageId", "unknown")

def lambda_handler(event, context):
    """
    Main Lambda entry point.
    """
    detail = event.get("detail", {})

    severity = parse_severity(detail.get("severity"))
    severity_label = classify_severity(severity)

    response_action, topic_arn = choose_response(severity_label)

    finding_summary = {
        "project": os.environ.get("PROJECT_NAME", "unknown"),
        "environment": os.environ.get("ENVIRONMENT", "unknown"),
        "response_action": response_action,
        "finding_id": detail.get("id", "unknown"),
        "finding_type": detail.get("type", "unknown"),
        "finding_title": detail.get("title", "unknown"),
        "finding_description": detail.get("description", "unknown"),
        "severity": severity,
        "severity_label": severity_label,
        "aws_account_id": detail.get(
            "accountId",
            event.get("account", "unknown"),
        ),
        "region": detail.get(
            "region",
            event.get("region", "unknown"),
        ),
        "resource_type": get_nested_value(
            detail,
            ["resource", "resourceType"],
        ),
        "service_name": get_nested_value(
            detail,
            ["service", "serviceName"],
        ),
        "event_first_seen": get_nested_value(
            detail,
            ["service", "eventFirstSeen"],
        ),
        "event_last_seen": get_nested_value(
            detail,
            ["service", "eventLastSeen"],
        ),
        "event_time": event.get("time", "unknown"),
        "processed_at": datetime.now(timezone.utc).isoformat(),
        "lambda_request_id": getattr(
            context,
            "aws_request_id",
            "unknown",
        ),
    }

    print("GUARDDUTY_FINDING_SUMMARY")
    print(json.dumps(finding_summary, indent=2, default=str))

    notification_sent = False
    sns_message_id = None

    if response_action != "log_only" and not topic_arn:
        raise RuntimeError(
            f"Missing SNS topic ARN for response action: {response_action}"
        )

    if topic_arn:
        try:
            sns_message_id = publish_alert(
                topic_arn,
                finding_summary,
            )

            notification_sent = True

            print("SNS_NOTIFICATION_SENT")
            print(
                json.dumps(
                    {
                        "response_action": response_action,
                        "severity_label": severity_label,
                        "sns_message_id": sns_message_id,
                    },
                    indent=2,
                )
            )

        except (BotoCoreError, ClientError) as error:
            print("SNS_NOTIFICATION_FAILED")
            print(str(error))

            # Raise the error again so Lambda records a failed invocation.
            raise

    else:
        print("NO_SNS_NOTIFICATION")
        print(
            "Low-severity finding was stored in CloudWatch Logs only."
        )

    return {
        "processed": True,
        "finding_id": finding_summary["finding_id"],
        "severity_label": severity_label,
        "response_action": response_action,
        "notification_sent": notification_sent,
        "sns_message_id": sns_message_id,
    }