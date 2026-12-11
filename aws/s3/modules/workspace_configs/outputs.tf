# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

variable "workspace" {
  type        = string
  description = <<EOT
    The Terraform workspace that is selected before Terraform runs.
    It is used to determine which values to use when creating the resources in the root `vpc/` directory.
  EOT
}

locals {
  workspaces = {
    development-use1-s3 = local.development-use1-s3
    production-use1-s3  = local.production-use1-s3
  }
}

output "values" {
  description = "These are the inputs that will be used to create the resources in the root `vpc/` directory."
  value       = local.workspaces[var.workspace]
}
