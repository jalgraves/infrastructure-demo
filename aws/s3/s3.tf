# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

module "s3" {
  # source code: https://github.com/HqOapp/terraform-aws-s3-bucket
  #checkov:skip=CKV_TF_1:Sourcing from github requires credentials that are unavailable when running TFC
  source = "./modules/s3_bucket"

  for_each = {
    for bucket_name, bucket in local.configs.buckets : bucket_name => bucket
  }

  bucket_name         = each.key
  policy              = each.value.policy
  cors_rules          = try(each.value.cors_rules, [])
  object_ownership    = each.value.object_ownership
  public_access_block = try(each.value.public_access_block, local.default_public_access_block)
  versioning          = each.value.versioning
}
