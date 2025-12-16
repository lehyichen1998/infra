module "auth0" {
  source             = "../../components/security/auth0-client"
  client_name        = var.client_name
  client_description = var.client_description
  ui_domain          = var.ui_domain
  callback_path      = var.callback_path
  app_type           = var.app_type
}

module "auth0_server" {
  source      = "../../components/security/auth0-server"
  server_name = var.server_name
  api_domain  = var.api_domain
}

module "auth0_server_scopes" {
  source             = "../../components/security/auth0-server-scope"
  resource_server_id = module.auth0_server.registry.id
  api_scopes         = var.api_scopes
}

module "auth0_action" {
  source      = "../../components/security/auth0-action"
  count       = var.code != null ? 1 : 0
  action_name = var.action_name
  runtime     = var.runtime
  code        = var.code
}

module "secrets" {
  source      = "../../components/security/secret"
  secret_name = var.secret_name
  secret_string = jsonencode({
    ClientId     = module.auth0.registry.client_id
    ClientSecret = module.auth0.registry.client_secret
    Secret       = module.auth0.registry.secret
    Audience     = module.auth0_server.registry.server_identifier
    Auth0Domain  = var.auth0_domain
  })
}
