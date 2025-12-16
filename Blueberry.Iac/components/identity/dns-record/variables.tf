variable "alb_dns_name" {
  description = "ALB DNS name"
  type        = string
}

variable "alb_zone_id" {
  description = "ALB zone ID"
  type        = string
}

variable "subdomain" {
  description = "Subdomain"
  type        = string
}

variable "zone_id" {
  description = "Route53 zone ID"
  type        = string
}
