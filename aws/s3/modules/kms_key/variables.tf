# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

variable "bypass_policy_lockout_safety_check" {
  description = "Whether to bypass the key policy lockout safety check. Setting this value to true increases the risk that the KMS key becomes unmanageable."
  type        = bool
  default     = false
}

variable "customer_master_key_spec" {
  description = "Specifies the type of KMS key to create. Valid values are: SYMMETRIC_DEFAULT, RSA_2048, RSA_3072, RSA_4096, ECC_NIST_P256, ECC_NIST_P384, ECC_NIST_P521, ECC_SECG_P256K1, HMAC_224, HMAC_256, HMAC_384, HMAC_512."
  type        = string
  default     = "SYMMETRIC_DEFAULT"
}

variable "deletion_window_in_days" {
  description = "Specifies the number of days in which the KMS key is deleted after destruction. Valid values are between 7 and 30 days."
  type        = number
  default     = 7
}

variable "description" {
  description = "Specifies the description of the KMS key."
  type        = string
  default     = null
}

variable "enable_key_rotation" {
  description = "Specifies whether key rotation is enabled for the KMS key. Valid values are true or false."
  type        = bool
  default     = false
}

variable "key_usage" {
  description = "Specifies the intended use of the KMS key. Valid values are ENCRYPT_DECRYPT or SIGN_VERIFY."
  type        = string
  default     = "ENCRYPT_DECRYPT"
}

variable "multi_region" {
  description = "Specifies whether the KMS key is a multi-region key. Valid values are true or false."
  type        = bool
  default     = false
}

variable "key_policy" {
  description = "Specifies the key policy of the KMS key. The key policy is a JSON document that defines who can use and manage the KMS key."
  type        = string
  default     = null
}

variable "name" {
  description = "Specifies the name of the KMS key."
  type        = string
  default     = null
}

variable "alias" {
  description = "Specifies the alias of the KMS key. The alias must begin with 'alias/' and can contain only alphanumeric characters, forward slashes (/), underscores (_), and dashes (-)."
  type        = string
  default     = null

  validation {
    condition     = var.alias == null || startswith(var.alias, "alias/")
    error_message = "alias must begin with 'alias/'."
  }
}

variable "tags" {
  description = "A map of tags to assign to the KMS key."
  type        = map(string)
  default     = {}
}

variable "is_enabled" {
  description = "Specifies whether the KMS key is enabled. Valid values are true or false."
  type        = bool
  default     = true
}

variable "region" {
  description = "The AWS region in which to create the KMS key. Defaults to the region set in the provider configuration."
  type        = string
  default     = null
}

variable "rotation_time_in_days" {
  description = "Custom period of time between each rotation date. Must be a number between 90 and 2560 (inclusive)"
  type        = number
  default     = null
}

variable "customer_master_key_spec" {
  description = "Specifies the type of KMS key to create. Valid values are: SYMMETRIC_DEFAULT, RSA_2048, RSA_3072, RSA_4096, ECC_NIST_P256, ECC_NIST_P384, ECC_NIST_P521, ECC_SECG_P256K1, HMAC_224, HMAC_256, HMAC_384, HMAC_512."
  type        = string
  default     = "SYMMETRIC_DEFAULT"
}

variable "custom_key_store_id" {
  description = "Specifies the ID of the custom key store in which to create the KMS key. If you specify this parameter, the KMS key is created in a custom key store."
  type        = string
  default     = null
}
