# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

variable "workspace" {
  type        = string
  description = <<EOT
    The Terraform workspace that is selected before Terraform runs.
    It is used to determine which values to use when creating the resources in the root `bedrock/` directory.
  EOT
}

locals {
  workspaces = {
    development-use1-bedrock = local.development-use1-bedrock
    production-use1-bedrock  = local.production-use1-bedrock
  }
}

output "values" {
  description = "These are the inputs that will be used to create the resources in the root `bedrock/` directory."
  value       = local.workspaces[var.workspace]
}
