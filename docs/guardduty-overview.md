# Amazon GuardDuty Overview

## What Is GuardDuty?

Amazon GuardDuty is a managed threat detection service for AWS accounts.

It analyzes AWS activity and generates security findings when suspicious or potentially malicious behavior is detected.

## Why This Project Uses GuardDuty

This project uses GuardDuty because it provides managed threat detection without requiring me to build every detection rule manually.

GuardDuty helps detect activity related to:

- Reconnaissance
- Compromised credentials
- Suspicious API calls
- Suspicious EC2 behavior
- Known malicious IP communication

## Detection vs Prevention

GuardDuty is not a firewall.

GuardDuty does not automatically block activity.

GuardDuty helps answer:

```text
What suspicious activity happened?
Which resource was involved?
How severe is the finding?
When did it happen?
What should I investigate next?