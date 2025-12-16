variable "fqdn" {
  description = "Fully qualified domain name for the certificate record"
  type        = string
  default     = ""
}

variable "name" {
  description = "Name"
  type        = string
}

variable "content" {
  description = "Content"
  type        = string
}

variable "zone_id" {
  description = "Cloudflare zone ID"
  type        = string
}

variable "proxied" {
  description = "Whether the CNAME record should be proxied through Cloudflare"
  type        = bool
  default     = true
  nullable    = false
}
