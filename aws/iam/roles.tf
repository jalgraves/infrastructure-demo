# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+


locals {
  default_roles = {
    "bedrock-agentcore-${local.configs.region_code}" = {
      description             = "Role for executing bedrock functions. Managed via Terraform workspace ${terraform.workspace}."
      exclude_accounts        = ["security", "log"]
      create_instance_profile = false
      assume_role             = templatefile("${path.module}/policies/assume-role.json.tfpl", { identifier = "bedrock-agentcore.amazonaws.com" })
      policies                = ["bedrock-agentcore-${local.configs.region_code}"]
    }
    "lambda-${local.configs.region_code}" = {
      description             = "Role for executing lambda functions. Managed via Terraform workspace ${terraform.workspace}."
      exclude_accounts        = ["security", "log", "development"]
      create_instance_profile = false
      assume_role             = templatefile("${path.module}/policies/assume-role.json.tfpl", { identifier = "lambda.amazonaws.com" })
      policies = [
        #"lambda-policy-${local.configs.region_code}",
        "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole",
        "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
      ]
    }
  }
  all_roles = merge(
    {
      for role_name, role in local.default_roles : role_name => role if !contains(role.exclude_accounts, local.configs.account_name)
    },
    local.configs.roles
  )
}

resource "aws_iam_role" "this" {
  for_each = {
    for role_name, role in local.all_roles : role_name => role
  }
  description        = each.value.description
  name               = each.key
  assume_role_policy = each.value.assume_role
  tags = {
    Name       = each.key
    costCenter = data.aws_caller_identity.current.user_id
  }
}

resource "aws_iam_instance_profile" "this" {
  for_each = {
    for role_name, role in local.all_roles : role_name => role
    if try(role.create_instance_profile, false)
  }
  name = each.key
  role = aws_iam_role.this[each.key].name
}

resource "aws_iam_role_policy_attachment" "this" {
  for_each = {
    for item in flatten([
      for role_name, role in local.all_roles : [
        for policy_name in role.policies : {
          role_name   = role_name
          policy_name = policy_name
        }
      ]
    ])
    : "${item.role_name}:${item.policy_name}" => item
  }
  policy_arn = try(aws_iam_policy.this[each.value.policy_name].arn, each.value.policy_name)
  role       = aws_iam_role.this[each.value.role_name].name
}
