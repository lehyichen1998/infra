
resource "temporalcloud_namespace" "default" {
  name               = format("%s-%s", var.namespace_name, var.environment)
  regions            = ["aws-ap-southeast-2"]
  accepted_client_ca = base64encode(tls_self_signed_cert.ca.cert_pem)
  retention_days     = local.retention_days

  codec_server = {
    endpoint                         = local.codec_server_endpoint
    include_cross_origin_credentials = true
    pass_access_token                = true
  }
}
