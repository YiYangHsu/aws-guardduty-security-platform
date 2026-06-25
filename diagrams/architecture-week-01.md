# Week 1 Architecture Diagram

## Final Target Architecture

```text
+----------------+
|   AWS Account  |
+----------------+
        |
        v
+----------------+
|   CloudTrail   |
+----------------+
        |
        v
+----------------+
|   GuardDuty    |
+----------------+
        |
        v
+----------------+
|  Security Hub  |
+----------------+
        |
        v
+----------------+
|  EventBridge   |
+----------------+
     |       |
     v       v
+------+   +--------+
| SNS  |   | Lambda |
+------+   +--------+
   |          |
   v          v
+-------+  +----------------+
| Email |  | CloudWatch Logs|
+-------+  +----------------+