# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  development-use1-iam = {
    account_name    = "development"
    environment     = "development"
    region          = "us-east-1"
    region_code     = "use1"
    automated_users = {}
    roles           = {}
    policies        = {}
  }
}
