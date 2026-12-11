# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  production-use1-iam = {
    account_name    = "production"
    environment     = "production"
    region          = "us-east-1"
    region_code     = "use1"
    automated_users = {}
    roles           = {}
  }
}
