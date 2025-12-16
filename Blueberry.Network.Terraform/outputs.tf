output "prism_api" {
  value = {
    subnet_a_id        = module.prism_api_network.registry.subnet_a_id
    subnet_b_id        = module.prism_api_network.registry.subnet_b_id
    subnet_c_id        = module.prism_api_network.registry.subnet_c_id
    nat_route_table_id = module.prism_api_network.registry.nat_route_table_id
    security_group_id  = module.prism_api_network.registry.security_group_id
  }
}

output "prism_ui" {
  value = {
    subnet_a_id        = module.prism_ui_network.registry.subnet_a_id
    subnet_b_id        = module.prism_ui_network.registry.subnet_b_id
    subnet_c_id        = module.prism_ui_network.registry.subnet_c_id
    nat_route_table_id = module.prism_ui_network.registry.nat_route_table_id
    security_group_id  = module.prism_ui_network.registry.security_group_id
  }
}

output "perks_ui" {
  value = {
    subnet_a_id        = module.perks_ui_network.registry.subnet_a_id
    subnet_b_id        = module.perks_ui_network.registry.subnet_b_id
    subnet_c_id        = module.perks_ui_network.registry.subnet_c_id
    nat_route_table_id = module.perks_ui_network.registry.nat_route_table_id
    security_group_id  = module.perks_ui_network.registry.security_group_id
  }
}

output "onboarding_api" {
  value = {
    subnet_a_id        = module.onboarding_api_network.registry.subnet_a_id
    subnet_b_id        = module.onboarding_api_network.registry.subnet_b_id
    subnet_c_id        = module.onboarding_api_network.registry.subnet_c_id
    nat_route_table_id = module.onboarding_api_network.registry.nat_route_table_id
    security_group_id  = module.onboarding_api_network.registry.security_group_id
  }
}

output "onboarding_ui" {
  value = {
    subnet_a_id        = module.onboarding_ui_network.registry.subnet_a_id
    subnet_b_id        = module.onboarding_ui_network.registry.subnet_b_id
    subnet_c_id        = module.onboarding_ui_network.registry.subnet_c_id
    nat_route_table_id = module.onboarding_ui_network.registry.nat_route_table_id
    security_group_id  = module.onboarding_ui_network.registry.security_group_id
  }
}

output "identity" {
  value = {
    subnet_a_id           = module.identity_network.registry.subnet_a_id
    subnet_b_id           = module.identity_network.registry.subnet_b_id
    subnet_c_id           = module.identity_network.registry.subnet_c_id
    nat_route_table_id    = module.identity_network.registry.nat_route_table_id
    security_group_id     = module.identity_network.registry.security_group_id
    alb_security_group_id = module.identity_network.registry.alb_security_group_id
  }
}

output "dx_background_service" {
  value = var.environment != "staging" ? {
    subnet_a_id        = module.dx_background_service_network[0].registry.subnet_a_id
    subnet_b_id        = module.dx_background_service_network[0].registry.subnet_b_id
    subnet_c_id        = module.dx_background_service_network[0].registry.subnet_c_id
    nat_route_table_id = module.dx_background_service_network[0].registry.nat_route_table_id
    security_group_id  = module.dx_background_service_network[0].registry.security_group_id
  } : null
}

output "partners_rtte_consumer" {
  value = {
    subnet_a_id        = module.partners_rtte_consumer_network.registry.subnet_a_id
    subnet_b_id        = module.partners_rtte_consumer_network.registry.subnet_b_id
    subnet_c_id        = module.partners_rtte_consumer_network.registry.subnet_c_id
    nat_route_table_id = module.partners_rtte_consumer_network.registry.nat_route_table_id
    security_group_id  = module.partners_rtte_consumer_network.registry.security_group_id
  }
}

output "perks_rtte_consumer" {
  description = "Outputs for Perks RTTE Consumer network module including subnet IDs, NAT route table, and security group."
  value = {
    subnet_a_id        = module.perks_rtte_consumer_network.registry.subnet_a_id
    subnet_b_id        = module.perks_rtte_consumer_network.registry.subnet_b_id
    subnet_c_id        = module.perks_rtte_consumer_network.registry.subnet_c_id
    nat_route_table_id = module.perks_rtte_consumer_network.registry.nat_route_table_id
    security_group_id  = module.perks_rtte_consumer_network.registry.security_group_id
  }
}

output "prism_price_alert" {
  description = "Outputs for Prism Price Alert network module including subnet IDs, NAT route table, and security group."
  value = {
    subnet_a_id        = module.prism_price_alert_network.registry.subnet_a_id
    subnet_b_id        = module.prism_price_alert_network.registry.subnet_b_id
    subnet_c_id        = module.prism_price_alert_network.registry.subnet_c_id
    nat_route_table_id = module.prism_price_alert_network.registry.nat_route_table_id
    security_group_id  = module.prism_price_alert_network.registry.security_group_id
  }
}

output "payment-orchestration-api" {
  description = "Outputs for Payment Orchestration Api network module including subnet IDs, NAT route table, and security group."
  value = {
    subnet_a_id        = module.payment_orchestration_api_network.registry.subnet_a_id
    subnet_b_id        = module.payment_orchestration_api_network.registry.subnet_b_id
    subnet_c_id        = module.payment_orchestration_api_network.registry.subnet_c_id
    nat_route_table_id = module.payment_orchestration_api_network.registry.nat_route_table_id
    security_group_id  = module.payment_orchestration_api_network.registry.security_group_id
  }
}