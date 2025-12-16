locals {
  fully_qualified_namespace = format("%s-%s.%s", var.namespace_name, var.environment, "c8m6x")
  retention_days            = var.environment == "production" ? 30 : 7
  _codec_server_subdomain   = var.environment == "production" ? "temporalcodec" : "staging.temporalcodec"
  codec_server_endpoint     = format("https://%s.blueberrytechnologies.io", local._codec_server_subdomain)
}
