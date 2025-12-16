output "registry" {
  value = {
    role_arn = var.use_existing_event_bus ? var.event_role_arn : module.event_api_invoke_iam[0].registry.arn
  }
}
