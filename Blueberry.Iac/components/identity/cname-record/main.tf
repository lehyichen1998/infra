resource "cloudflare_record" "cf_record" {
  zone_id         = var.zone_id
  name            = var.name
  content         = var.content
  type            = "CNAME"
  allow_overwrite = true
  proxied         = var.proxied
}

resource "cloudflare_certificate_pack" "cf_cert_pack" {
  count                 = var.proxied ? 1 : 0
  zone_id               = var.zone_id
  certificate_authority = "google"
  hosts                 = [var.fqdn]
  type                  = "advanced"
  validation_method     = "txt"
  validity_days         = 30
  depends_on            = [cloudflare_record.cf_record]
  cloudflare_branding   = false
}
