# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

# Configuration for resources that will be managed within the AWS organization

locals {
  account_name        = "management"
  region              = "us-east-1"
  region_code         = "use1"
  remote_state_bucket = "management-terraform-remote-state-drjq1fqo"
  aws_service_access_principals = [
    "account-access.amazonaws.com",
    "account.amazonaws.com",
    "compute-optimizer.amazonaws.com",
    "cloudtrail.amazonaws.com",
    "config.amazonaws.com",
    "cost-optimization-hub.bcm.amazonaws.com",
    "fms.amazonaws.com",
    "guardduty.amazonaws.com",
    "iam.amazonaws.com",
    "network-security-manager.amazonaws.com",
    "notifications.amazonaws.com",
    "securityhub.amazonaws.com",
    "servicecatalog.amazonaws.com",
    "servicequotas.amazonaws.com",
    "sso.amazonaws.com",
    "wellarchitected.amazonaws.com",
    "macie.amazonaws.com",
    "inspector2.amazonaws.com",
    "malware-protection.guardduty.amazonaws.com"

  ]
  cost_allocation_tags = {
    "aws:createdBy" = {
      status = "Active"
    }
    "accountTag/terraformWorkspace" = {
      status = "Active"
    }
    "accountTag/environment" = {
      status = "Active"
    }
    "accountTag/regionCode" = {
      status = "Active"
    }
    "accountTag/provisioner" = {
      status = "Active"
    }
  }
  okta_enabled = false
  organizational_units = {
    # Groups of AWS accounts, used for applying the same controls to multiple accounts
    # Each key represents a single organizational unit
    # The value is an empty object, as the organizational unit itself does not have additional configuration in this context
    ous = {
      audit = {
        policies = []
      }
      security = {
        policies = []
      }
      infrastructure = {
        policies = []
      }
      pending = {
        # Accounts that are in a pending state
        policies = []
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
      enabled                  = true
      organizational_unit      = "audit"
      delegated_admin_services = []
      policies = {
        region-deny = {
          values = {
            allowed_regions = ["us-east-1"]
          }
        }
      }
    }
    identity-delegated-admin = {
      enabled                  = true
      organizational_unit      = "security"
      delegated_admin_services = []
      policies                 = {}
    }
    security = {
      # Security account for Security Hub and other security services
      enabled                  = true
      organizational_unit      = "root"
      delegated_admin_services = ["securityhub.amazonaws.com", "config.amazonaws.com", "network-security-manager.amazonaws.com"]
      policies                 = {}
    }
    development = {
      organizational_unit      = "infrastructure"
      delegated_admin_services = []
      policies = {
        region-deny = {
          values = {
            allowed_regions = ["us-east-1"]
          }
        }
      }
    }
    production = {
      organizational_unit      = "infrastructure"
      delegated_admin_services = []
      policies = {
        region-deny = {
          values = {
            allowed_regions = ["us-east-1"]
          }
        }
      }
    }
    data-cac1 = {
      delegated_admin_services = []
      organizational_unit      = "pending"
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
      organizational_unit      = "pending"
      delegated_admin_services = []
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
  }
}
