# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  management-use1-okta = {
    environment = "admin"
    region      = "us-east-1"
    groups = {
      devops = {
        description   = "Created via Terraform workspace ${terraform.workspace}"
        member_groups = []
      }
      engineers = {
        description   = "Created via Terraform workspace ${terraform.workspace}"
        member_groups = []
      }
    }
    saml_apps = {
      aws = {
        enabled    = true
        admin_note = "AWS console SAML app. Created via Terraform workspace ${terraform.workspace}"
        app_settings = {
          # Get values from AWS IAM Identity Center Identity Source configuration
          acsURL   = "https://us-east-1.sso.signin.aws/platform/saml/acs/4941442d50d753fa-e2d2-4a3f-8676-44655444a0fc"
          entityID = "https://us-east-1.signin.aws.amazon.com/platform/saml/94481478-4091-7033-3510-eb5b17ffacb6"
        }
        attribute_statements = []
        label                = "AWS"
        preconfigured_app    = "amazon_aws_sso"
        response_signed      = false
        saml_version         = "2.0"
        groups = {
          devops    = { priority = 1 }
          engineers = { priority = 2 }
        }
      }
      aws_federation = {
        enabled              = true
        admin_note           = "AWS Account Federation app. Created via Terraform workspace ${terraform.workspace}"
        app_settings         = {}
        attribute_statements = []
        label                = "AWS Account Federation"
        preconfigured_app    = "amazon_aws"
        response_signed      = false
        saml_version         = "2.0"
        groups               = {}
      }
    }
  }
}
