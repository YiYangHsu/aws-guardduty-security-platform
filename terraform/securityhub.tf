resource "aws_securityhub_account" "main" {
  enable_default_standards = false

  depends_on = [aws_guardduty_detector.main]
}