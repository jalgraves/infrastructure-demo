# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  production-use1-cloudfront = {
    account_name = "production"
    environment  = "production"
    region       = "us-east-1"
    region_code  = "use1"

    sites = {
      jalgraves = {
        domain      = "jalgraves.com"
        bucket_name = "jalgraves-production-use1-cloudfront-static-site"
      }
    }
  }
}
