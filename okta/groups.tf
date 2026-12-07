# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

resource "okta_group" "this" {
  for_each = {
    for group_name, group in local.configs.groups : group_name => group
  }
  name        = each.key
  description = each.value.description
}

resource "okta_group_rule" "this" {
  # When a user is added to one of the member groups in local.configs.groups the user
  # will automatically be added to the parent group
  for_each = {
    for item in flatten([
      for group_name, group in local.configs.groups : [
        for member in group.member_groups : {
          name         = group_name
          member_group = member
        }
      ]
    ])
    : "${item.name}:${item.member_group}" => item
  }
  name              = "add-to-${each.value.name}"
  status            = "ACTIVE"
  group_assignments = [okta_group.this[each.value.name].id]
  expression_type   = "urn:okta:expression:1.0"
  expression_value  = "isMemberOfGroup('${okta_group.this[each.value.member_group].id}')"
}

# resource "okta_group_memberships" "this" {
#   for_each = {
#     for item in flatten([
#       for group_name, group in local.configs.groups : [
#         for member in group.member_groups : {
#           name         = group_name
#           member_group = member
#         }
#       ]
#     ])
#     : "${item.name}:${item.member_group}" => item
#   }
#   group_id = okta_group.this[each.value.name].id
#   users    = data.okta_group.default[each.value.member_group].users
# }
