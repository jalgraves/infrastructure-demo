# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

# Bedrock configurations specific to the production-use1 environment are defined here.

locals {
  production-use1-bedrock = {
    environment  = "production"
    account_name = "production"
    region       = "us-east-1"
    region_code  = "use1"
  }
}
