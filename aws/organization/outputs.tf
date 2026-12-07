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

# output "config" {
#   value = aws_config_configuration_aggregator.organization
# }

output "costoptimizationhub_enrollment_status" {
  value = aws_costoptimizationhub_enrollment_status.this
}

data "aws_iam_saml_provider" "this" {
  arn = "arn:aws:iam::337677661059:saml-provider/AWSSSO_b27164e0d1f6e98b_DO_NOT_DELETE"
}

output "saml" {
  value = data.aws_iam_saml_provider.this
}

data "aws_ssoadmin_instances" "this" {}

output "ssoadmin_instances" {
  value = data.aws_ssoadmin_instances.this
}

# data "aws_ssoadmin_principal_application_assignments" "this" {}

# output "ssoadmin_principal_application_assignments" {
#   value = data.aws_ssoadmin_principal_application_assignments.this
# }
