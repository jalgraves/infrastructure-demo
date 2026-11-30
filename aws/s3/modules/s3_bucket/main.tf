# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

variable "bucket_name" {
  description = "The name of the S3 bucket."
  type        = string
}

variable "bucket_acl" {
  type        = string
  default     = "private"
  description = "The canned ACL to apply. Defaults to 'private'"
}

variable "bucket_key_enabled" {
  type        = bool
  default     = true
  description = "Whether or not to use Amazon S3 Bucket Keys for SSE-KMS. Defaults to true"
}

variable "bucket_analytics" {
  type        = bool
  default     = false
  description = "https://docs.aws.amazon.com/AmazonS3/latest/userguide/analytics-storage-class.html"
}

variable "bucket_name" {
  type        = string
  description = "The name of the S3 bucket. Must be globally unique"
}

variable "bucket_policy" {
  default     = {}
  description = "A valid bucket policy JSON document"
}

variable "encryption" {
  type = object({
    enabled = bool
  })
  default = {
    enabled = true
  }
  description = "Configuration block for encryption"
}

variable "force_destroy" {
  type    = bool
  default = false
}

variable "object_ownership" {
  type    = string
  default = "BucketOwnerPreferred"
}

variable "public_access_block" {
  type = object({
    block_public_acls       = bool
    block_public_policy     = bool
    ignore_public_acls      = bool
    restrict_public_buckets = bool
  })
  default = {
    block_public_acls       = true
    block_public_policy     = true
    ignore_public_acls      = true
    restrict_public_buckets = true
  }
  description = "Configuration block to restrict public access"
}

variable "transfer_acceleration_status" {
  type    = string
  default = "Suspended"
}

variable "versioning_status" {
  type        = string
  default     = "Enabled"
  description = <<EOF
    Versioning is a means of keeping multiple variants of an object in the same bucket.
    You can use versioning to preserve, retrieve, and restore every version of every
    object stored in your Amazon S3 bucket. With versioning, you can easily recover
    from both unintended user actions and application failures
    https://docs.aws.amazon.com/AmazonS3/latest/userguide/Versioning.html
  EOF
}

variable "lifecycle_rules" {
  type        = list(any)
  description = <<EOF
    Rules in an S3 Lifecycle configuration to tell S3 to transition objects to another Amazon S3 storage class:
    https://docs.aws.amazon.com/AmazonS3/latest/userguide/lifecycle-transition-general-considerations.html
    https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-class-intro.html
  EOF
  default = [{
    abort_incomplete_multipart_upload = []
    id                                = null
    expiration                        = []
    filter                            = []
    noncurrent_version_expiration     = []
    noncurrent_version_transition     = []
    status                            = "Enabled"
    transitions                       = []
  }]
}
