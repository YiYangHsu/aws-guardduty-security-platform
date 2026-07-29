# Terraform Study Notes - Week 1

## Week 1: Terraform Foundation

### Topics Learned

* Infrastructure as Code (IaC)
* Terraform workflow (`init`, `fmt`, `validate`, `plan`)
* AWS Provider
* Remote S3 Backend
* Variables and Outputs
* Git and `.gitignore` best practices

### Key Takeaways

Terraform allows infrastructure to be managed as code instead of manually through the AWS Console. A typical workflow is:

`terraform init → terraform fmt → terraform validate → terraform plan → terraform apply`

I configured an AWS provider and an S3 remote backend to store the Terraform state securely. I also learned that `.tfstate` files should never be committed to Git, while `.terraform.lock.hcl` should be committed to ensure consistent provider versions.

One important lesson was that **Terraform backend configuration cannot use variables**. I initially tried `region = var.aws_region`, but Terraform returned **"Variables not allowed."** I learned this is because the backend is initialized before Terraform loads variables.

### Certification Focus

* Understand the Terraform workflow.
* Explain the purpose of providers, backends, variables, and outputs.
* Know why remote state and state locking are important.

## Week 3 Terraform Study Notes

### Resource

A Terraform resource creates, updates, or deletes infrastructure.

Example:

```hcl
resource "aws_guardduty_detector" "main" {
  enable = true
}

## Week 5 Terraform Study Notes

### EventBridge Rule

An EventBridge rule matches events using an event pattern.

In this project, the rule matches GuardDuty findings.

### EventBridge Target

An EventBridge target is where the matched event is sent.

In this project, the target is an SNS topic.

### SNS Topic

An SNS topic is a notification channel.

Subscribers receive messages published to the topic.

### Resource-Based Policy

The SNS topic policy allows EventBridge to publish messages to the topic.

### Terraform Concepts Practiced

- Event pattern using jsonencode
- SNS topic resource
- SNS email subscription
- IAM policy document data source
- Resource-based policy
- EventBridge rule
- EventBridge target
- Terraform outputs

### Week 6 Terraform Study Notes

### Lambda Function

Terraform can deploy AWS Lambda functions using the `aws_lambda_function` resource.

A Lambda function needs:

- Function name
- Runtime
- Handler
- IAM execution role
- Deployment package

### Archive Provider

The archive provider packages Lambda source code into a zip file.

### IAM Role

The Lambda execution role allows Lambda to access AWS services.

In this project, Lambda needs permission to write logs to CloudWatch Logs.

### Lambda Permission

`aws_lambda_permission` allows another AWS service to invoke the Lambda function.

In this project:

```text
EventBridge
      ↓
Lambda

## Week 7 Terraform Study Notes

### Infrastructure Refactoring

Terraform can update an existing architecture, not only create new resources.

Week 7 removes the direct EventBridge-to-SNS target and makes Lambda responsible for alert routing.

### Plan Review

The Week 7 plan intentionally includes resource destruction:

- Old EventBridge SNS target
- Old SNS topic policy

These removals must be reviewed before apply.

### Least Privilege IAM

The Lambda role receives only:

```text
sns:Publish

## Week 8 Terraform Study Notes

### for_each

`for_each` creates multiple resource instances from a map or set.

Example:

```hcl
resource "aws_cloudwatch_query_definition" "guardduty_hunting" {
  for_each = local.guardduty_hunting_queries

  name         = each.value.name
  query_string = each.value.query_string
}