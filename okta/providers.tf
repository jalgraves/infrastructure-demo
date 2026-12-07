# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+


terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    okta = {
      source  = "okta/okta"
      version = "8.0"
    }
  }
  backend "s3" {}
}

provider "aws" {
  region = local.configs.region
  default_tags {
    tags = {
      provisioner        = "terraform"
      terraformWorkspace = terraform.workspace
    }
  }
}

provider "okta" {
  # https://registry.terraform.io/providers/okta/okta/latest/docs
  base_url  = var.okta_base_url
  org_name  = var.okta_org_name
  api_token = var.okta_api_token
}
