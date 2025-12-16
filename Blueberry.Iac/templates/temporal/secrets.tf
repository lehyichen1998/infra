module "tls_key_secret" {
  source        = "../../components/security/secret"
  secret_name   = format("%s%s", var.temporal_pki_secret_prefix, "TemporalPrivateKey")
  secret_string = tls_private_key.default.private_key_pem
}

module "tls_cert_secret" {
  source        = "../../components/security/secret"
  secret_name   = format("%s%s", var.temporal_pki_secret_prefix, "TemporalCertificate")
  secret_string = tls_locally_signed_cert.default.cert_pem
}

resource "random_bytes" "codec_key" {
  length = 16
}

module "codec_config_secret" {
  source      = "../../components/security/secret"
  secret_name = format("%s%s", var.temporal_pki_secret_prefix, "TemporalCodecConfig")
  secret_string = jsonencode({
    KeyID     = var.namespace_name
    Namespace = local.fully_qualified_namespace
    KeyValue  = random_bytes.codec_key.hex
  })
}

