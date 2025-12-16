resource "auth0_client" "web_client" {
  name                = var.client_name
  description         = var.client_description
  app_type            = var.app_type
  is_first_party      = var.is_first_party != null ? var.is_first_party : true
  oidc_conformant     = var.oidc_conformant != null ? var.oidc_conformant : true
  callbacks           = var.app_type != "regular_web" ? [] : ["https://${var.ui_domain}${var.callback_path}"]
  allowed_origins     = var.app_type != "regular_web" ? [] : ["https://${var.ui_domain}"]
  allowed_logout_urls = var.app_type != "regular_web" ? [] : ["https://${var.ui_domain}"]
  web_origins         = var.app_type != "regular_web" ? [] : ["https://${var.ui_domain}"]
  grant_types         = var.grant_types
  jwt_configuration {
    lifetime_in_seconds = 300
    secret_encoded      = true
    alg                 = "RS256"
  }

  dynamic "refresh_token" {
    for_each = var.app_type == "regular_web" ? [1] : []
    content {
      leeway          = 0
      token_lifetime  = 2592000
      rotation_type   = "rotating"
      expiration_type = "expiring"
    }
  }
}

resource "auth0_client_credentials" "client_credentials" {
  authentication_method = "client_secret_post"
  client_id             = auth0_client.web_client.client_id
}

resource "random_password" "secret" {
  length  = 32
  special = false
}
