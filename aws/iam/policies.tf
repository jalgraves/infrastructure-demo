# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  default_policies = {
    "bedrock-agentcore-${local.configs.region_code}" = {
      description      = "Policy for bedrock-agentcore role. Managed via Terraform workspace ${terraform.workspace}"
      exclude_accounts = ["log", "security"]
      statements = [
        {
          sid       = "BedrockAgentcoreInvoke"
          actions   = ["bedrock:InvokeModel", "bedrock:InvokeModelWithResponseStream"]
          resources = ["*"]
          effect    = "Allow"
        }
      ]
    }
  }
  all_policies = merge(
    {
      for policy_name, policy in local.default_policies : policy_name => policy if !contains(policy.exclude_accounts, local.configs.account_name)
    },
    local.configs.policies
  )
}

data "aws_iam_policy_document" "this" {
  for_each = {
    for policy_name, policy in local.all_policies : policy_name => policy
  }
  dynamic "statement" {
    for_each = each.value.statements

    content {
      sid     = try(statement.value.sid, null)
      actions = statement.value.actions
      dynamic "condition" {
        for_each = try(statement.value.conditions, [])
        content {
          test     = condition.value.test
          variable = condition.value.variable
          values   = condition.value.values
        }
      }
      effect    = try(statement.value.effect, "Allow")
      resources = statement.value.resources
    }
  }
}

resource "aws_iam_policy" "this" {
  for_each = {
    for policy_name, policy in local.all_policies : policy_name => policy
  }
  name        = each.key
  path        = try(each.value.path, "/")
  description = each.value.description
  policy      = data.aws_iam_policy_document.this[each.key].json
  tags = {
    Name = each.key
  }
}
