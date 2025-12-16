output "registry" {
  value = {
    server_identifier = auth0_resource_server.resource_server.identifier
    id                = auth0_resource_server.resource_server.id
  }
}
