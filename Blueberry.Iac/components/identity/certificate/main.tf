resource "aws_acm_certificate" "certificate" {
  domain_name       = "${var.subdomain}.${var.domain}"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }
}

resource "cloudflare_record" "tls_validation_record" {
  for_each = {
    for item in aws_acm_certificate.certificate.domain_validation_options : item.domain_name => {
      name   = item.resource_record_name
      record = item.resource_record_value
      type   = item.resource_record_type
    }
  }

  zone_id         = var.zone_id
  allow_overwrite = true
  name            = each.value.name
  type            = each.value.type
  content         = each.value.record
}
