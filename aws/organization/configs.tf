# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

# Configuration for resources that will be managed within the AWS organization

locals {
  organizational_units = {
    # Groups of AWS accounts, used for applying the same controls to multiple accounts
    # Each key represents a single organizational unit
    # The value is an empty object, as the organizational unit itself does not have additional configuration in this context
    ous = {
      api = {
        policies = [
          "s3-bucket-deny"
        ]
      }
      audit = {
        policies = []
      }
      data = {
        policies = [
          "s3-bucket-deny"
        ]
      }
    }
  }
  account_policies = {
    kms-region-decrypt-deny = {
      description = "Deny KMS decrypt outside approved regions"
      type        = "SERVICE_CONTROL_POLICY"
      template = {
        file = "kms-region-decrypt-deny.json.tfpl"
      }
    }
    region-deny = {
      description = "Deny all regions except for the allowed regions. Managed via Terraform workspace ${terraform.workspace}"
      type        = "SERVICE_CONTROL_POLICY"
      template = {
        file = "region-deny.json.tfpl"
      }
    }
  }
  policies = {
    s3-bucket-deny = {
      description = "Deny insecure S3 bucket creation"
      type        = "RESOURCE_CONTROL_POLICY"
      statements = [
        {
          effect = "Deny"
          principals = [
            {
              type        = "AWS"
              identifiers = ["*"]
            }
          ]
          action   = ["s3:*"]
          resource = ["*"]
          conditions = [
            {
              test     = "NumericLessThan"
              variable = "s3:TlsVersion"
              values   = ["1.2"]
            }
          ]
        },
        {
          effect = "Deny"
          principals = [
            {
              type        = "AWS"
              identifiers = ["*"]
            }
          ]
          action   = ["s3:PutBucketPublicAccessBlock"]
          resource = ["*"]
        }
      ]
    }
  }
  accounts = {
    # Member accounts within the organization
    # Each key represents a single AWS account within the organization
    log = {
      # Audit account for logging purposes
      enabled             = false
      email               = var.log_email
      organizational_unit = "audit"
      policies = {
        region-deny = {
          values = {
            allowed_regions = ["us-east-1"]
          }
        }
      }
    }
    security = {
      # Security account for Security Hub and other security services
      enabled             = false
      email               = var.security_email
      organizational_unit = "root"
      policies = {
        region-deny = {
          values = {
            allowed_regions = ["us-east-1"]
          }
        }
      }
    }
    api-euw1 = {
      email               = var.api_euw1_email
      organizational_unit = "api"
      policies = {
        region-deny = {
          values = {
            allowed_regions = ["eu-west-1"]
          }
        }
      }
    }
    api-use1 = {
      email               = var.api_use1_email
      organizational_unit = "api"
      policies = {
        region-deny = {
          values = {
            allowed_regions = ["us-east-1"]
          }
        }
      }
    }
    data-ape1 = {
      email               = var.data_ape1_email
      organizational_unit = "data"
      policies = {
        region-deny = {
          values = {
            allowed_regions = ["ap-east-1"]
          }
        }
        kms-region-decrypt-deny = {
          values = {
            allowed_regions = ["eu-west-1"]
          }
        }
      }
    }
    data-cac1 = {
      email               = var.data_cac1_email
      organizational_unit = "data"
      policies = {
        region-deny = {
          values = {
            allowed_regions = ["ca-central-1"]
          }
        }
        kms-region-decrypt-deny = {
          values = {
            allowed_regions = ["eu-west-1"]
          }
        }
      }
    }
    data-euc1 = {
      email               = var.data_euc1_email
      organizational_unit = "data"
      policies = {
        region-deny = {
          values = {
            allowed_regions = ["eu-central-1"]
          }
        }
        kms-region-decrypt-deny = {
          values = {
            allowed_regions = ["eu-west-1"]
          }
        }
      }
    }
    data-use2 = {
      email               = var.data_use2_email
      organizational_unit = "data"
      policies = {
        region-deny = {
          values = {
            allowed_regions = ["us-east-2"]
          }
        }
        kms-region-decrypt-deny = {
          values = {
            allowed_regions = ["eu-west-1"]
          }
        }
      }
    }
  }

}
