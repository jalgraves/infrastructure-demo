# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

data "aws_iam_policy_document" "this" {
  count = var.policy != {} ? 1 : 0
  dynamic "statement" {
    for_each = var.policy.statements

    content {
      sid     = try(statement.value.sid, null)
      actions = statement.value.actions
      dynamic "condition" {
        for_each = try(statement.value.conditions, [])
        content {
          test     = condition.value.test
          variable = condition.value.variable
          values   = condition.value.values
        }
      }
      dynamic "principals" {
        for_each = statement.value.principals
        content {
          type        = principals.value.type
          identifiers = principals.value.identifiers
        }
      }
      effect    = try(statement.value.effect, "Allow")
      resources = statement.value.resources
    }
  }
}

resource "aws_s3_bucket_policy" "this" {
  # Attaches a policy to an S3 bucket resource
  # https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucket-policies.html
  count  = var.policy != {} ? 1 : 0
  bucket = aws_s3_bucket.this.id
  policy = data.aws_iam_policy_document.this[0].json
}
