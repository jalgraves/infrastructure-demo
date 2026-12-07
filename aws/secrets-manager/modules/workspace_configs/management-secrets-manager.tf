# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  management-secrets-manager = {
    account_name = "management"
    environment  = "admin"
    region       = "us-east-1"
    region-code  = "use1"
    github_repos = {
      infrastructure-demo = {
        secrets = {
          account-emails = {
            description    = "Member accounts and email addresses. Created via Terraform workspace ${terraform.workspace}"
            enabled        = true
            default_values = {}
            tags           = {}
          }
          github = {
            description    = "GitHub secrets. Created via Terraform workspace ${terraform.workspace}"
            enabled        = true
            default_values = {}
            tags           = {}
          }
          okta = {
            description    = "Okta secrets. Created via Terraform workspace ${terraform.workspace}"
            enabled        = true
            default_values = {}
            tags           = {}
          }
        }
      }
    }
  }
}
