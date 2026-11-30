# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  api-use1-ecr = {
    account_name = local.account_name
    region       = "us-east-1"
    clusters = {
      services = {
        api-use1 = {
          port               = 3000,
          public             = true
          image              = "${local.account_id}.dkr.ecr.${local.region}.amazonaws.com/api:0.1.72"
          healthcheck        = "/"
          certificate_domain = "${local.account_name}.aws.jalgraves.com"
          desired_count      = 1
          capacity_provider  = "FARGATE_SPOT"
          secrets            = []
        }
      }
    }
  }
}
