# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  identity-delegated-admin-iam-idp = {
    account_name = "identity-delegated-admin"
    environment  = "admin"
    region       = "us-east-1"
    region_code  = "use1"
    groups = {
      devops = {
        accounts = {
          development = { policies = [] }
          production  = { policies = [] }
          security    = { policies = [] }
          log         = { policies = [] }
        }
        default_permissions_set = "AdministratorAccess"
      }
      engineers = {
        accounts = {
          development = { policies = [] }
          production  = { policies = [] }
          security    = { policies = [] }
          log         = { policies = [] }
        }
        default_permissions_set = "ReadOnlyAccess"
      }
    }
  }
}
