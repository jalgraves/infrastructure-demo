# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

resource "okta_app_saml" "this" {
  for_each = {
    for app_name, app in local.configs.saml_apps : app_name => app
    if app.enabled
  }
  app_settings_json = jsonencode(each.value.app_settings)
  admin_note        = each.value.admin_note
  honor_force_authn = try(each.value.honor_force_authn, false)
  label             = each.value.label
  preconfigured_app = each.value.preconfigured_app
  response_signed   = each.value.response_signed
  saml_version      = each.value.saml_version
  dynamic "attribute_statements" {
    for_each = each.value.attribute_statements
    content {
      type   = attribute_statements.value.type
      name   = attribute_statements.value.name
      values = attribute_statements.value.values
    }
  }
}

# resource "aws_iam_saml_provider" "this" {
#   for_each = {
#     for item in flatten([
#       for app_name, app in local.configs.saml_apps : [
#         for provider in app.iam_providers : {
#           app_name = app_name
#           name     = provider.name
#         }
#       ] if app.enabled
#     ])
#     : "${item.app_name}:${item.name}" => item
#   }
#   name                   = each.value.name
#   saml_metadata_document = okta_app_saml.this[each.value.app_name].metadata
# }

resource "okta_app_group_assignments" "saml" {
  for_each = {
    for app_name, app in local.configs.saml_apps : app_name => app
    if length(app.groups) > 0
  }
  app_id = okta_app_saml.this[each.key].id

  dynamic "group" {
    for_each = each.value.groups
    content {
      id       = okta_group.this[group.key].id
      priority = group.value.priority
      profile  = jsonencode(try(group.value.profile, {}))
    }
  }

  lifecycle {
    ignore_changes = [
      group[0].priority,
      group[1].priority,
      group[2].priority,
      group[3].priority
    ]
  }
}
