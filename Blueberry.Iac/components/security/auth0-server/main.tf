resource "auth0_resource_server" "resource_server" {
  name                                            = var.server_name
  identifier                                      = "https://${var.api_domain}"
  skip_consent_for_verifiable_first_party_clients = true
  allow_offline_access                            = true
  enforce_policies                                = true
  token_dialect                                   = "access_token_authz"
}
