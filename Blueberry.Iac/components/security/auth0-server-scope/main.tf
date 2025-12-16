locals {
  api_scopes = var.api_scopes
}

resource "auth0_resource_server_scope" "scope" {
  for_each = toset(local.api_scopes)

  resource_server_identifier = var.resource_server_id
  scope                      = each.value
}
