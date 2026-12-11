# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  policies = {
    # These policies grant IAM permissions to users that authenticate through Okta.
    # The permissions in a policy are granted in addition to the permissions that are
    # granted in an Okta group's default_permissions_set
    engineers = {
      description  = "Okta group Engineering permissions. Created via Terraform workspace ${terraform.workspace}"
      display_name = "GroupsEngineers"
      statements = [
        {
          sid = "GroupsEngineersSTS"
          actions = [
            "sts:GetServiceBearerToken",
          ]
          conditions = []
          effect     = "Allow"
          resources  = ["*"]
        },
        {
          actions = [
            "lambda:CreateAlias",
            "lambda:CreateFunction",
            "lambda:DeleteAlias",
            "lambda:DeleteFunction",
            "lambda:DeleteLayerVersion",
            "lambda:Get*",
            "lambda:InvokeAsync",
            "lambda:InvokeFunction",
            "lambda:InvokeFunctionUrl",
            "lambda:List*",
            "lambda:PublishLayerVersion",
            "lambda:PublishVersion",
            "lambda:UpdateAlias",
            "lambda:UpdateFunctionCode",
          ]
          conditions = []
          resources  = ["*"]
          sid        = "GroupsEngineersLambda"
          effect     = "Allow"
        },
        {
          actions = [
            "ecr:DeleteLifecyclePolicy",
            "ecr:ReplicateImage",
            "ecr:PutReplicationConfiguration",
            "ecr:PutLifecyclePolicy",
            "ecr:PutRegistryPolicy",
          ],
          resources = ["*"]
          sid       = "GroupsEngineersECR"
        },
        {
          actions = [
            "iam:CreateRole",
            "iam:DeleteRole",
          ]
          resources = ["*"]
          sid       = "GroupsEngineersIAM"
        },
        {
          actions = [
            "codeartifact:Get*",
            "codeartifact:List*"
          ]
          resources = ["*"]
          sid       = "GroupsEngineersCodeArtifact"
        },
        {
          actions = [
            "secretsmanager:GetSecretValue",
            "secretsmanager:ListSecrets",
            "secretsmanager:DescribeSecret",
            "secretsmanager:PutSecretValue"
          ]
          resources = ["*"]
          conditions = [
            {
              test     = "StringEquals"
              variable = "aws:ResourceTag/SecretType"
              values   = ["service", "data"]
            }
          ]
          sid = "GroupsEngineersSecrets"
        },
        {
          actions = [
            "translate:TranslateText"
          ]
          resources = ["*"]
          sid       = "GroupsEngineersTranslate"
        }
      ]
    }
    engineering-secrets = {
      description  = "Okta group Engineering permissions. Created via Terraform workspace ${terraform.workspace}"
      display_name = "OktaGroupEngineeringSecrets"
      statements = [
        {
          actions = [
            "secretsmanager:GetSecretValue",
            "secretsmanager:ListSecrets",
            "secretsmanager:DescribeSecret",
            "secretsmanager:PutSecretValue"
          ]
          resources = ["*"]
          conditions = [
            {
              test     = "StringEquals"
              variable = "aws:ResourceTag/SecretType"
              values   = ["service", "data"]
            }
          ]
          sid = "OktaGroupsEngineeringSecrets"
        }
      ]
    }
    engineering-secrets-read = {
      description  = "Okta group Engineering permissions. Created via Terraform workspace ${terraform.workspace}"
      display_name = "OktaGroupEngineeringSecretsRead"
      statements = [
        {
          actions = [
            "secretsmanager:GetSecretValue",
            "secretsmanager:ListSecrets",
            "secretsmanager:DescribeSecret"
          ]
          resources = ["*"]
          conditions = [
            {
              test     = "StringEquals"
              variable = "aws:ResourceTag/SecretType"
              values   = ["service", "data"]
            }
          ]
          sid = "OktaGroupsEngineeringSecretsRead"
        }
      ]
    }
  }
}

data "aws_iam_policy_document" "this" {
  for_each = {
    for policy_name, policy in local.policies : policy_name => policy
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

locals {
  policy_builder = {
    # Allows for policies in each Okta group to be iterated over
    for group_name, group in local.groups : group_name => [
      for account in keys(local.configs.accounts) : [
        for policy in group.accounts[account].policies : {
          account = account
          group   = group_name
          name    = policy
        } if contains(keys(local.groups[group_name].accounts), account)
      ] if try(group.accounts[account].policies, []) != []
    ]
  }
  # Remove groups, []) with no policies for an account
  group_policies = { for group_name, group in local.policy_builder : group_name => group if group != [] }
}

resource "aws_ssoadmin_permission_set_inline_policy" "this" {
  # AWS SSO only supports one IAM inline policy per permission set
  # Other policies can be attached to the permission sets but they must exist
  # in the AWS account where access is being given.
  for_each = {
    for item in flatten([
      for group_name, policies in local.group_policies : [
        for policy in policies : {
          account = policy[0].account
          name    = policy[0].name
          group   = policy[0].group
        } if contains(keys(local.groups[group_name].accounts), policy[0].account)
      ]
    ])
    : "${item.account}:${item.group}.${item.name}" => item
  }
  inline_policy      = data.aws_iam_policy_document.this[each.value.name].json
  instance_arn       = tolist(data.aws_ssoadmin_instances.this.arns)[0]
  permission_set_arn = aws_ssoadmin_permission_set.this["${each.value.account}:${each.value.group}"].arn
  depends_on         = [local.group_policies]
}
