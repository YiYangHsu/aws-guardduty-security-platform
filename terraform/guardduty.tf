resource "aws_guardduty_detector" "main" {
  enable = true

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-guardduty"
    }
  )
}