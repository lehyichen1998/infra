resource "aws_route53_record" "record" {
  zone_id = var.zone_id
  name    = var.subdomain
  type    = "A"

  alias {
    evaluate_target_health = false
    name                   = var.alb_dns_name
    zone_id                = var.alb_zone_id
  }
}
