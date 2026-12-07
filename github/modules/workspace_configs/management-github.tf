# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  management-github = {
    aws_account_name = "management"
    aws_region       = "us-east-1"
    aws_region_code  = "use1"
    environment      = "admin"
    repositories = {
      infrastructure-demo = {
        description = "My Terraform playground. Examples and infrastructure for a multi-account, multi-region AWS environment"
        visibility  = "public"
        template    = {}
      }
    }
  }
}
