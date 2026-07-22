## `docs/severity-routing.md`

Add:

```markdown
# GuardDuty Severity Routing

## Purpose

Not every finding requires the same response.

The platform routes findings according to their severity.

## Decision Flow

```text
Finding received
      ↓
Read severity
      ↓
Classify severity
      ↓
Choose response