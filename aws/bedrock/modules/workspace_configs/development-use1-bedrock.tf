# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

# Bedrock configurations specific to the development-use1 environment are defined here.

locals {
  development-use1-bedrock = {
    environment  = "development"
    account_name = "development"
    region       = "us-east-1"
    region_code  = "use1"
  }
}
