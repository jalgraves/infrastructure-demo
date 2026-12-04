# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

data "aws_secretsmanager_secret_version" "account_emails" {
  secret_id = "account-emails"
}

resource "aws_organizations_account" "this" {
  for_each = {
    for account_name, account in local.accounts : account_name => account
    if try(account.enabled, true)
  }
  name              = each.key
  email             = try(jsondecode(data.aws_secretsmanager_secret_version.account_emails.secret_string)[each.key], each.value.email)
  close_on_deletion = true
  parent_id         = each.value.organizational_unit == "root" ? aws_organizations_organization.this.roots[0].id : aws_organizations_organizational_unit.this[each.value.organizational_unit].id
}
