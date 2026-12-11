# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

output "roles" {
  value = {
    for role_name, role in local.all_roles : role_name => {
      arn  = try(aws_iam_role.this[role_name].arn, null)
      path = try(aws_iam_role.this[role_name].path, null)
    }
  }
}
