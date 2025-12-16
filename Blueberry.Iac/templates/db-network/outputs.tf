output "registry" {
  value = {
    security_group_id = module.security_group.registry.id
  }
}
