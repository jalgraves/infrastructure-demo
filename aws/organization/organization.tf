# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

resource "aws_organizations_organization" "this" {
  feature_set                   = "ALL"
  aws_service_access_principals = local.aws_service_access_principals

  enabled_policy_types = [
    "RESOURCE_CONTROL_POLICY",
    "SERVICE_CONTROL_POLICY",
    "GUARDDUTY_POLICY",
    "S3_POLICY"
  ]

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_servicequotas_service_quota" "accounts" {
  # Increase the maximum number of accounts allowed in the organization.
  quota_code   = "L-E619E033"
  service_code = "organizations"
  value        = 100
  lifecycle {
    ignore_changes = [value]
  }
}

resource "aws_organizations_organizational_unit" "this" {
  for_each = {
    for ou_name, ou in local.organizational_units.ous : ou_name => ou
  }
  name      = each.key
  parent_id = aws_organizations_organization.this.roots[0].id
}

resource "aws_costoptimizationhub_enrollment_status" "this" {
  depends_on              = [aws_organizations_organization.this]
  include_member_accounts = true
}

resource "aws_ce_cost_allocation_tag" "this" {
  for_each = {
    for tag_key, tag in local.cost_allocation_tags : tag_key => tag
  }
  tag_key = each.key
  status  = each.value.status
}
