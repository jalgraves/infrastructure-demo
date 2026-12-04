# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

output "accounts" {
  value = {
    for account_name, account in local.accounts : account_name => {
      id = try(aws_organizations_account.this[account_name].id, null)
    }
  }
}

output "organization_roots" {
  value = aws_organizations_organization.this.roots
}

output "config" {
  value = aws_config_configuration_aggregator.organization
}

output "costoptimizationhub_enrollment_status" {
  value = aws_costoptimizationhub_enrollment_status.this
}
