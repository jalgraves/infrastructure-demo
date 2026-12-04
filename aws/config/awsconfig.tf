# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

resource "aws_config_delivery_channel" "this" {
  name           = "awsconfig-${local.configs.region_code}"
  s3_bucket_name = aws_s3_bucket.recorder.bucket
}

resource "aws_config_configuration_recorder" "this" {
  name     = "awsconfig-${local.configs.region_code}"
  role_arn = aws_iam_role.recorder.arn
}

resource "aws_config_configuration_recorder_status" "this" {
  name       = aws_config_configuration_recorder.this.name
  is_enabled = true
  depends_on = [aws_config_delivery_channel.this]
}

resource "aws_config_configuration_aggregator" "organization" {
  depends_on = [aws_iam_role_policy_attachment.organization]

  name = "orgnanization"

  organization_aggregation_source {
    all_regions = true
    role_arn    = aws_iam_role.recorder.arn
  }

  #account_aggregation_source {
  # account_ids = [for account_name, account in local.accounts : aws_organizations_account.this[account_name].id]
  #}
}
