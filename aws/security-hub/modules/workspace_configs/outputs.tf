# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

variable "workspace" {
  type        = string
  description = <<EOT
    The Terraform workspace that is selected before Terraform runs.
    It is used to determine which values to use when creating the resources in the root `organization-policies/` directory.
  EOT
}

locals {
  workspaces = {
    security-use1-security-hub = local.security-use1-security-hub
  }
}

output "values" {
  description = "These are the inputs that will be used to create the resources in the root `organization-policies/` directory."
  value       = local.workspaces[var.workspace]
}
