# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  identity-delegated-admin-iam-idp = {
    account_name = "identity-delegated-admin"
    environment  = "admin"
    region       = "us-east-1"
    region_code  = "use1"
    accounts = {
      development = {
        groups = {
          devops    = local.default_groups["devops"]
          engineers = local.default_groups["engineers"]
        }
      }
      production = {
        groups = {
          devops    = local.default_groups["devops"]
          engineers = local.default_groups["engineers"]
        }
      }
      identity-delegated-admin = {
        groups = {
          devops = local.default_groups["devops"]
        }
      }
      log = {
        groups = {
          devops = local.default_groups["devops"]
        }
      }
      security = {
        groups = {
          devops = local.default_groups["devops"]
        }
      }
    }
  }
}
