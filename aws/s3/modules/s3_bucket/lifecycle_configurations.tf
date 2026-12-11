# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

resource "aws_s3_bucket_lifecycle_configuration" "this" {
  count  = var.lifecycle_rules[0].id != null ? 1 : 0
  bucket = aws_s3_bucket.this.id

  dynamic "rule" {
    for_each = var.lifecycle_rules

    content {
      id     = rule.value.id
      status = rule.value.status

      dynamic "abort_incomplete_multipart_upload" {
        for_each = can(rule.value.abort_incomplete_multipart_upload) ? rule.value.abort_incomplete_multipart_upload : []
        content {
          days_after_initiation = abort_incomplete_multipart_upload.value.days_after_initiation
        }
      }

      dynamic "expiration" {
        for_each = rule.value.expiration == [] ? [] : rule.value.expiration
        content {
          days = expiration.value.days
        }
      }

      dynamic "filter" {
        for_each = rule.value.filter == [] ? [] : rule.value.filter

        content {
          prefix = try(filter.value.prefix, "")

          dynamic "and" {
            for_each = can(filter.value.and) ? [filter.value.and] : []

            content {
              prefix = try(and.value.prefix, "")
              tags   = try(and.value.tags, {})
            }
          }
        }
      }

      dynamic "transition" {
        for_each = can(rule.value.transitions) ? rule.value.transitions : []

        content {
          days          = transition.value.days
          storage_class = transition.value.storage_class
        }
      }

      dynamic "noncurrent_version_expiration" {
        for_each = can(rule.value.noncurrent_version_expiration) ? rule.value.noncurrent_version_expiration : []

        content {
          noncurrent_days = noncurrent_version_expiration.value.noncurrent_days
        }
      }

      dynamic "noncurrent_version_transition" {
        for_each = can(rule.value.noncurrent_version_transition) ? rule.value.noncurrent_version_transition : []

        content {
          noncurrent_days = noncurrent_version_transition.value.noncurrent_days
          storage_class   = noncurrent_version_transition.value.storage_class
        }
      }
    }
  }
}
