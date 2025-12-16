resource "temporalcloud_namespace_export_sink" "default" {
  count = var.environment == "production" ? 1 : 0

  namespace = temporalcloud_namespace.default.id
  sink_name = format("%s-%s", var.namespace_name, "export")
  enabled   = true

  s3 = {
    aws_account_id = "173039244958"
    bucket_name    = "bbm-temporal-backups-prod"
    region         = "ap-southeast-2"
    role_name      = "temporal-exporter-role"
    kms_arn        = ""
  }
}
