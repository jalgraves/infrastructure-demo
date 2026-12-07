# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

data "aws_ssoadmin_instances" "this" {}
resource "aws_ssoadmin_permission_set" "default" {
  # Create predefined permission set with AWS managed policies
  # https://docs.aws.amazon.com/singlesignon/latest/userguide/permissionsetpredefined.html
  for_each         = toset(["AdministratorAccess", "ReadOnlyAccess"])
  name             = each.value
  description      = "Default ${each.value} permissions set created via Terraform workspace ${terraform.workspace}"
  instance_arn     = tolist(data.aws_ssoadmin_instances.this.arns)[0]
  session_duration = "PT12H"
}

resource "aws_ssoadmin_permission_set" "this" {
  # Create permission sets for each account and each Okta group that will
  # have access to that AWS account
  for_each = {
    for item in flatten([
      for account_name, account in local.configs.accounts : [
        for group_name, group in account.groups : {
          account      = account_name
          name         = group_name
          display_name = substr("${title(account_name)}${replace(group_name, " ", "")}", 0, 32)
        } if contains(keys(local.configs.groups[group_name].accounts), account_name)
      ]
    ])
    : "${item.account}:${item.name}" => item
  }
  # 32 characters is the maximum length allowed for the name
  name             = each.value.display_name
  description      = "Okta group ${each.value.name} permissions. Created via Terraform workspace ${terraform.workspace}"
  instance_arn     = tolist(data.aws_ssoadmin_instances.this.arns)[0]
  session_duration = "PT12H"
  tags = {
    AccountName = each.value.account
    Name        = each.value.display_name
    OktaGroup   = each.value.name
  }
}

resource "aws_ssoadmin_managed_policy_attachment" "default" {
  for_each = {
    for item in flatten([
      for account_name, account in local.configs.accounts : [
        for group_name, group in account.groups : {
          account        = account_name
          default_policy = group.default_permissions_set
          name           = group_name
        } if contains(keys(local.configs.groups[group_name].accounts), account_name)
      ]
    ])
    : "${item.account}:${item.name}:${item.default_policy}" => item
  }
  instance_arn       = tolist(data.aws_ssoadmin_instances.this.arns)[0]
  managed_policy_arn = "arn:aws:iam::aws:policy/${each.value.default_policy}"
  permission_set_arn = aws_ssoadmin_permission_set.this["${each.value.account}:${each.value.name}"].arn
}

resource "aws_ssoadmin_managed_policy_attachment" "this" {
  for_each           = toset(["AdministratorAccess", "ReadOnlyAccess"])
  instance_arn       = tolist(data.aws_ssoadmin_instances.this.arns)[0]
  managed_policy_arn = "arn:aws:iam::aws:policy/${each.value}"
  permission_set_arn = aws_ssoadmin_permission_set.default[each.value].arn
}

data "aws_identitystore_group" "this" {
  # These groups were previously created by Okta when added added to AWS SAML app in okta/modules/admin/apps.tf
  for_each = {
    for item in flatten([
      for account_name, account in local.configs.accounts : [
        for group_name, group in account.groups : {
          account = account_name
          name    = group_name
        } if contains(keys(local.configs.groups[group_name]["accounts"]), account_name)
      ]
    ])
    # Here we name the object meaning that the created resources output will be available
    # at data.aws_identitystore_group.this[<object name>]. The <object name> will be made up of the
    # account name and the group name. Example data.aws_identitystore_group.this["development:DevOps Engineer"]
    : "${item.account}:${item.name}" => item
  }
  identity_store_id = tolist(data.aws_ssoadmin_instances.this.identity_store_ids)[0]

  alternate_identifier {
    unique_attribute {
      attribute_path  = "DisplayName"
      attribute_value = each.value.name
    }
  }
}

resource "aws_ssoadmin_account_assignment" "this" {
  for_each = {
    for item in flatten([
      for account_name, account in local.configs.accounts : [
        for group_name, group in account.groups : {
          account    = account_name
          account_id = account.account_id
          name       = group_name
        } if contains(keys(local.configs.groups[group_name]["accounts"]), account_name)
      ]
    ])
    # Here we name the object meaning that the created resources output will be available
    # at aws_ssoadmin_account_assignment.this[<object name>]. The <object name> will be made up of the
    # account name and the group name. Example aws_ssoadmin_account_assignment.this["load:aws-admins"]
    : "${item.account}:${item.name}" => item
  }
  instance_arn       = tolist(data.aws_ssoadmin_instances.this.arns)[0]
  permission_set_arn = aws_ssoadmin_permission_set.this["${each.value.account}:${each.value.name}"].arn
  principal_id       = data.aws_identitystore_group.this["${each.value.account}:${each.value.name}"].group_id
  principal_type     = "GROUP"
  target_id          = each.value.account_id
  target_type        = "AWS_ACCOUNT"
}
