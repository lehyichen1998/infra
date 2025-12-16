output "registry" {
  value = {
    arn            = module.secrets.registry.arn
    api_identifier = module.auth0_server.registry.server_identifier
  }
}
