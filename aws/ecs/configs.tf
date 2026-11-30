# +-+-+-+-+ +-+-+-+ +-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+ +-+-+-+-+-+-+ +-+-+-+-+

data "aws_caller_identity" "current" {}

module "configs" {
  source    = "./modules/workspace_configs"
  workspace = terraform.workspace
}

locals {
  account_id  = data.aws_caller_identity.current.account_id
  bucket_name = var.remote_state_bucket != null ? var.remote_state_bucket : "${local.configs.account_name}-remote-state"
  configs     = module.configs.values
}
