# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

terraform {
  required_providers {
    ns1 = {
      source = "ns1-terraform/ns1"
    }
  }
}

variable "ns1_apikey" {
  description = "NS1 API Key"
  type        = string
}

provider "ns1" {
  apikey                 = var.ns1_apikey
  rate_limit_parallelism = 60
}
