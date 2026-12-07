# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

data "terraform_remote_state" "okta" {
  # These are resources that have previously been created in the okta/ directory
  count   = local.okta_enabled ? 1 : 0
  backend = "s3"
  config = {
    bucket = local.remote_state_bucket
    key    = "env:/${local.account_name}-${local.region_code}-okta/okta/${local.account_name}-${local.region_code}.tfstate"
    region = local.region
  }
}
