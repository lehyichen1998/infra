module "event_bus" {
  source                 = "../../components/orchestration/event-bus"
  name                   = var.event_bus_name
  use_existing_event_bus = var.use_existing_event_bus
}

module "event_api_invoke_iam" {
  source         = "../../components/security/event-api-invoke-iam"
  event_bus_name = module.event_bus.registry.name
  event_bus_arn  = module.event_bus.registry.arn
  count          = var.use_existing_event_bus ? 0 : 1
}

module "event_connection_api_key" {
  source        = "../../components/orchestration/event-connection-api-key"
  name          = var.connection_name
  api_key_name  = var.connection_api_key_name
  api_key_value = var.connection_api_key_value
}

module "event_api_destination" {
  source              = "../../components/orchestration/event-api-destination"
  name                = var.api_destination_name
  invocation_endpoint = var.api_destination_invocation_endpoint
  http_method         = var.api_destination_http_method
  connection_arn      = module.event_connection_api_key.registry.arn
}

module "event_rule" {
  source                    = "../../components/orchestration/event-rule"
  name                      = var.event_rule_name
  event_bus_name            = module.event_bus.registry.name
  event_pattern_source      = var.event_pattern_source
  event_pattern_detail_type = var.event_pattern_detail_type
  target_arn                = module.event_api_destination.registry.arn
  role_arn                  = var.use_existing_event_bus ? var.event_role_arn : module.event_api_invoke_iam[0].registry.arn
  maximum_retry_attempts    = var.maximum_retry_attempts
}

module "event_schedule" {
  source                    = "../../components/orchestration/event-schedule"
  name                      = var.event_schedule_name
  target_arn                = module.event_bus.registry.arn
  role_arn                  = var.use_existing_event_bus ? var.event_role_arn : module.event_api_invoke_iam[0].registry.arn
  schedule_expression       = var.schedule_expression
  event_pattern_detail_type = var.event_pattern_detail_type
  event_pattern_source      = var.event_pattern_source
  state                     = var.event_schedule_state
}

