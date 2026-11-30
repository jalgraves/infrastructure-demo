# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

resource "aws_organizations_policy" "accounts" {
  # These are policies that will be applied to specific accounts in the organization
  for_each = {
    for item in flatten([
      for policy_name, policy in local.account_policies : [
        for account_name, account in local.accounts : {
          policy_name  = policy_name
          account_name = account_name
          description  = policy.description
          type         = policy.type
          template     = policy.template.file
          values       = account.policies[policy_name].values
        } if contains(keys(account.policies), policy_name) && try(account.enabled, true)
      ]
    ])
    : "${item.policy_name}:${item.account_name}" => item
  }
  name        = "${each.value.policy_name}-${each.value.account_name}"
  description = each.value.description
  type        = each.value.type
  content     = templatefile("${path.module}/policies/${each.value.template}", each.value.values)
}

resource "aws_organizations_policy_attachment" "accounts" {
  for_each = {
    for item in flatten([
      for policy_name, policy in local.account_policies : [
        for account_name, account in local.accounts : {
          policy_name  = policy_name
          account_name = account_name
        } if contains(keys(account.policies), policy_name) && try(account.enabled, true)
      ]
    ])
    : "${item.policy_name}:${item.account_name}" => item
  }
  policy_id = aws_organizations_policy.accounts["${each.value.policy_name}:${each.value.account_name}"].id
  target_id = aws_organizations_account.this[each.value.account_name].id
}

data "aws_iam_policy_document" "this" {
  for_each = {
    for policy_name, policy in local.policies : policy_name => policy
  }
  dynamic "statement" {
    for_each = each.value.statements

    content {
      sid         = try(statement.value.sid, null)
      actions     = try(statement.value.action, null)
      not_actions = try(statement.value.not_actions, null)
      effect      = statement.value.effect
      resources   = statement.value.resource
      dynamic "condition" {
        for_each = try(statement.value.conditions, [])
        content {
          test     = condition.value.test
          variable = condition.value.variable
          values   = condition.value.values
        }
      }
      dynamic "principals" {
        for_each = try(statement.value.principals, [])
        iterator = principal
        content {
          type        = principal.value.type
          identifiers = principal.value.identifiers
        }
      }
    }
  }
}

resource "aws_organizations_policy" "this" {
  for_each = {
    for policy_name, policy in local.policies : policy_name => policy
  }
  name        = each.key
  description = each.value.description
  type        = each.value.type
  content     = data.aws_iam_policy_document.this[each.key].json
}

resource "aws_organizations_policy_attachment" "this" {
  for_each = {
    for item in flatten([
      for ou_name, ou in local.organizational_units.ous : [
        for policy_name in ou.policies : {
          ou_name     = ou_name
          policy_name = policy_name
        }
      ]
    ])
    : "${item.ou_name}:${item.policy_name}" => item
  }
  policy_id = aws_organizations_policy.this[each.value.policy_name].id
  target_id = aws_organizations_organizational_unit.this[each.value.ou_name].id
}
