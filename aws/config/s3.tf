# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+


resource "aws_s3_bucket" "recorder" {
  bucket_prefix = "awsconfig-recorder-${local.configs.region_code}-"
}
