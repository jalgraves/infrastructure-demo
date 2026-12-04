# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.74.0"
    }
  }
  backend "s3" {}
}

provider "aws" {
  region = local.configs.region
  default_tags {
    tags = {
      environment        = local.configs.environment
      provisioner        = "terraform"
      regionCode         = local.configs.region_code
      terraformWorkspace = terraform.workspace
    }
  }
}
