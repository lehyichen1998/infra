output "registry" {
  value = {
    subnet_id = module.subnet.registry.id
  }
}
