# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  identity-delegated-admin-secrets-manager = {
    account_name = "identity-delegated-admin"
    environment  = "admin"
    region       = "us-east-1"
    region-code  = "use1"
    github_repos = {
      infrastructure-demo = {
        secrets = {
          account-ids = {
            description    = "Member account IDs. Created via Terraform workspace ${terraform.workspace}"
            enabled        = true
            default_values = {}
            tags           = {}
          }
        }
      }
    }
  }
}
