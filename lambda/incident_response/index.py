import json
import os
from datetime import datetime, timezone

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


def lambda_handler(event, context):
    detail = event.get("detail", {})

    severity = parse_severity(detail.get("severity"))

    finding_summary = {
        "project": os.environ.get("PROJECT_NAME", "unknown"),
        "environment": os.environ.get("ENVIRONMENT", "unknown"),
        "response_action": "log_and_triage",
        "finding_id": detail.get("id", "unknown"),
        "finding_type": detail.get("type", "unknown"),
        "finding_title": detail.get("title", "unknown"),
        "finding_description": detail.get("description", "unknown"),
        "severity": severity,
        "aws_account_id": detail.get("accountId", event.get("account", "unknown")),
        "region": detail.get("region", event.get("region", "unknown")),
        "resource_type": get_nested_value(detail, ["resource", "resourceType"]),
        "service_name": get_nested_value(detail, ["service", "serviceName"]),
        "event_first_seen": get_nested_value(detail, ["service", "eventFirstSeen"]),
        "event_last_seen": get_nested_value(detail, ["service", "eventLastSeen"]),
        "event_time": event.get("time", "unknown"),
        "processed_at": datetime.now(timezone.utc).isoformat(),
    }

    print("GUARDDUTY_FINDING_SUMMARY")
    print(json.dumps(finding_summary, indent=2, default=str))

    if severity >= 7.0:
        decision = "HIGH severity finding. Escalate for urgent investigation."
    elif severity >= 4.0:
        decision = "MEDIUM severity finding. Review during security triage."
    else:
        decision = "LOW severity finding. Log for visibility."

    print("INCIDENT_RESPONSE_DECISION")
    print(decision)

    return {
        "statusCode": 200,
        "body": finding_summary,
    }