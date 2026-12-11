# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

variable "abac" {
  type = object({
    enabled = bool
    status  = string
  })
  default = {
    enabled = true
    status  = "Enabled"
  }
  description = <<EOF
    Attribute-based access control (ABAC) is an authorization strategy that defines permissions based on attributes.
    ABAC is a flexible, scalable approach to access control that can help you manage permissions in dynamic environments.
    https://docs.aws.amazon.com/IAM/latest/UserGuide/access_iam-attributes.html
  EOF
}

variable "bucket_name" {
  description = "The name of the S3 bucket."
  type        = string
}

variable "bucket_prefix" {
  description = "The prefix to use for the S3 bucket name."
  type        = string
  default     = null
}

variable "bucket_namespace" {
  description = "The namespace to use for the S3 bucket name."
  type        = string
  default     = "global"
}

variable "bucket_analytics" {
  type        = bool
  default     = false
  description = "https://docs.aws.amazon.com/AmazonS3/latest/userguide/analytics-storage-class.html"
}

variable "cors_rules" {
  type        = list(any)
  description = "Rules in an S3 CORS configuration to tell S3 to allow cross-origin requests"
  default     = []
}

variable "object_lock_enabled" {
  type        = bool
  default     = false
  description = "Whether or not to enable object lock for the bucket. Defaults to false. This argument is not supported in all regions or partitions"
}

variable "bucket_policy" {
  default     = {}
  description = "A valid bucket policy JSON document"
}

variable "kms_key_arn" {
  type        = string
  description = "The ARN of the KMS key to use for server-side encryption of the S3 bucket."
  default     = null
  nullable    = true
}

variable "logging" {
  type = object({
    enabled       = bool
    bucket_name   = string
    target_prefix = string
  })
  default = {
    enabled       = false
    bucket_name   = null
    target_prefix = null
  }
  description = "Configuration block for logging"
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

variable "versioning" {
  type = object({
    enabled = bool
    status  = string
  })
  default = {
    enabled = true
    status  = "Enabled"
  }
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

variable "policy" {
  type        = any
  default     = {}
  description = "The policy to attach to the S3 bucket."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "A map of tags to assign to the bucket."
}
