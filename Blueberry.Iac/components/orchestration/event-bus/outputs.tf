output "registry" {
  value = {
    arn  = local.event_bus_arn
    name = local.event_bus_name
  }
}
