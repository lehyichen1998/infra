resource "doppler_secret" "secret" {
  count    = var.project != null ? 1 : 0
  project  = var.project
  config   = var.config
  name     = var.name
  value    = var.value
}
