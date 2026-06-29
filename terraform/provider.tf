provider "aws" {
  region              = var.aws_region
  profile             = var.aws_profile
  allowed_account_ids = var.allowed_account_id == "" ? null : [var.allowed_account_id]

  default_tags {
    tags = local.common_tags
  }
}