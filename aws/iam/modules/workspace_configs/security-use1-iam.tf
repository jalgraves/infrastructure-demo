# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  security-use1-iam = {
    account_name    = "security"
    environment     = "admin"
    region          = "us-east-1"
    region_code     = "use1"
    automated_users = {}
    roles           = {}
  }
}
