# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

variable "workspace" {
  type        = string
  description = <<EOT
    The Terraform workspace that is selected before Terraform runs.
    It is used to determine which values to use when creating the resources in the root `cloudfront/` directory.
  EOT
}

locals {
  workspaces = {
    production-use1-cloudfront = local.production-use1-cloudfront
  }
}

output "values" {
  description = "These are the inputs that will be used to create the resources in the root `cloudfront/` directory."
  value       = local.workspaces[var.workspace]
}
