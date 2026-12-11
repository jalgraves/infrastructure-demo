# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

module "configs" {
  source    = "./modules/workspace_configs"
  workspace = terraform.workspace
}

locals {
  configs = module.configs.values
  groups  = module.configs.groups
}
