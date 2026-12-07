# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

variable "workspace" {
  type        = string
  description = <<EOT
    The Terraform workspace that is selected before Terraform runs.
    It is used to determine which values to use when creating the resources in the root `okta/` directory.
  EOT
}

locals {
  workspaces = {
    management-use1-okta = local.management-use1-okta
  }
}

output "values" {
  description = "These are the inputs that will be used to create the resources in the root `okta/` directory."
  value       = local.workspaces[var.workspace]
}
