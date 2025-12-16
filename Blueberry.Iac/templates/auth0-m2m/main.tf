module "auth0_m2m_client" {
  source             = "../../components/security/auth0-client"
  app_type           = "non_interactive"
  client_name        = var.client_name
  client_description = var.client_description
  grant_types        = ["client_credentials"]
  is_first_party     = var.is_first_party
  oidc_conformant    = var.oidc_conformant
}

module "auth0_m2m_client_grant" {
  source         = "../../components/security/auth0-client-grant"
  api_identifier = var.api_identifier
  client_id      = module.auth0_m2m_client.registry.client_id
  scopes         = var.scopes
}

module "secrets" {
  source         = "../../components/security/secret"
  count          = var.secret_name != null ? 1 : 0
  secret_name    = var.secret_name
  secret_string  = jsonencode({
    ClientId     = module.auth0_m2m_client.registry.client_id
    ClientSecret = module.auth0_m2m_client.registry.client_secret
    Audience     = var.api_identifier
    Endpoint     = var.client_endpoint
    OAuthEndpoint = "https://${var.auth0_domain}"
  })
}
