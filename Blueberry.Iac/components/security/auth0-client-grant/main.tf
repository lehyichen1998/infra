resource "auth0_client_grant" "client_grant" {
  audience  = var.api_identifier
  client_id = var.client_id
  scopes    = var.scopes

  lifecycle {
    ignore_changes = [client_id]
  }
}
