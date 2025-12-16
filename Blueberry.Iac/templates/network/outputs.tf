output "registry" {
  value = {
    subnet_a_id           = module.subnet_zone_a.registry.subnet_id
    subnet_b_id           = module.subnet_zone_b.registry.subnet_id
    subnet_c_id           = module.subnet_zone_c.registry.subnet_id
    nat_route_table_id    = module.nat_route_table.registry.id
    security_group_id     = module.security_group.registry.id
    alb_security_group_id = var.create_alb_security_group ? module.alb_security_group[0].registry.id : null
  }
}
