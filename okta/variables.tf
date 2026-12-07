# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

variable "okta_base_url" {
  description = "The base URL for the Okta instance."
  type        = string
}

variable "okta_org_name" {
  description = "The Okta organization name."
  type        = string
}

variable "okta_api_token" {
  description = "The API token for the Okta instance."
  type        = string
}
