# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

data "terraform_remote_state" "organization" {
  # These are resources that have previously been created in the aws/organization directory
  backend = "s3"
  config = {
    bucket = "management-terraform-remote-state-drjq1fqo"
    key    = "env:/management-organization/orgnization/management.tfstate"
    region = local.configs.region
  }
}
