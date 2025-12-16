output "registry" {
  value = {
    client_id     = module.auth0_m2m_client.registry.client_id
    client_secret = module.auth0_m2m_client.registry.client_secret
  }
}
