# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

resource "aws_securityhub_organization_admin_account" "this" {
  admin_account_id = aws_organizations_account.this["security"].id
  depends_on       = [aws_organizations_organization.this]
}

resource "aws_networksecuritymanager_admin_account" "this" {
  account_id = aws_organizations_account.this["security"].id
  priority   = 1
  depends_on = [aws_organizations_delegated_administrator.this]
}

resource "aws_fms_admin_account" "this" {
  account_id = aws_organizations_account.this["security"].id
}

resource "aws_config_aggregate_authorization" "this" {
  account_id            = aws_organizations_account.this["security"].id
  authorized_aws_region = "us-east-1"
}

resource "aws_cloudtrail_organization_delegated_admin_account" "this" {
  account_id = aws_organizations_account.this["log"].id
}

resource "aws_inspector2_delegated_admin_account" "this" {
  account_id = aws_organizations_account.this["security"].id
}

resource "aws_organizations_delegated_administrator" "this" {
  for_each = {
    for item in flatten([
      for account_name, account in local.accounts : [
        for service in account.delegated_admin_services : {
          account_name = account_name
          service      = service
        }
      ]
    ]) : "${item.account_name}:${item.service}" => item
  }
  account_id        = aws_organizations_account.this[each.value.account_name].id
  service_principal = each.value.service
}
