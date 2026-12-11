# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  development-use1-s3 = {
    account_name = "development"
    environment  = "development"
    region       = "us-east-1"
    region_code  = "use1"
    buckets = {
      development-use1-terraform-remote-state-672767113648 = {
        encryption       = { enabled = true }
        lifecycle_rules  = []
        object_ownership = "BucketOwnerEnforced"
        versioning = {
          enabled = true
          status  = "Enabled"
        }
        policy = {
          statements = [
            {
              sid     = "TerraformRemoteState"
              effect  = "Allow"
              actions = ["s3:*"]
              principals = [{
                type = "AWS"
                identifiers = [
                  "arn:aws:iam::672767113648:root",
                  "arn:aws:sts::672767113648:assumed-role/AWSReservedSSO_AdminAccess_c6c7729e61641111/test-user@jalgraves.com"
                ]
              }]
              resources = [
                "arn:aws:s3:::development-use1-terraform-remote-state-672767113648/*",
                "arn:aws:s3:::development-use1-terraform-remote-state-672767113648"
              ]
            }
          ]
        }
      }
    }
  }
}
