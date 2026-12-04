# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  account_id = data.aws_caller_identity.current.account_id
  workspaces = {
    development-use1-ecs = local.development-use1-ecs
    production-use1-ecs  = local.production-use1-ecs
  }
}

output "values" {
  description = "These are the inputs that will be used to create the resources in the root `vpc/` directory."
  value       = local.workspaces[var.workspace]
}
