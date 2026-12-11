# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  default_groups = {
    devops = {
      description = "DevOps team group. Managed via Terraform workspace ${terraform.workspace}"
      accounts = {
        development = { policies = [] }
        production  = { policies = [] }
        security    = { policies = [] }
        log         = { policies = [] }
      }
      default_permissions_set = "AdministratorAccess"
    }
    engineers = {
      description = "Engineers team group. Managed via Terraform workspace ${terraform.workspace}"
      accounts = {
        development = { policies = ["engineers"] }
        production  = { policies = [] }
        security    = { policies = [] }
        log         = { policies = [] }
      }
      default_permissions_set = "ReadOnlyAccess"
    }
  }
}
