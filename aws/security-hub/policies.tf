# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

resource "aws_organizations_policy" "accounts" {
  # These are policies that will be applied to specific accounts in the organization
  for_each = {
    for item in flatten([
      for policy_name, policy in local.configs.account_policies : [
        for account_name in policy.apply_to_accounts : {
          policy_name  = policy_name
          account_name = account_name
          description  = policy.description
          type         = policy.type
          template     = policy.template.file
          values       = policy.template.values
        }
      ]
    ])
    : "${item.policy_name}:${item.account_name}" => item
  }
  name        = "${each.value.policy_name}-${each.value.account_name}"
  description = each.value.description
  type        = each.value.type
  content = templatefile(
    "${path.module}/policies/${each.value.template}",
    {
      "${each.value.values}" = data.terraform_remote_state.organization.outputs.accounts[each.value.account_name][each.value.values]
    }
  )
}

resource "aws_organizations_policy_attachment" "accounts" {
  for_each = {
    for item in flatten([
      for policy_name, policy in local.configs.account_policies : [
        for account_name in policy.apply_to_accounts : {
          policy_name  = policy_name
          account_name = account_name
        }
      ]
    ])
    : "${item.policy_name}:${item.account_name}" => item
  }
  policy_id = aws_organizations_policy.accounts["${each.value.policy_name}:${each.value.account_name}"].id
  target_id = data.terraform_remote_state.organization.outputs.accounts[each.value.account_name].id
}
