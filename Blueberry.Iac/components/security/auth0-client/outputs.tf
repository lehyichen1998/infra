output "registry" {
  value = {
    client_id     = auth0_client.web_client.id
    client_secret = auth0_client_credentials.client_credentials.client_secret
    secret        = random_password.secret.result
  }
}
