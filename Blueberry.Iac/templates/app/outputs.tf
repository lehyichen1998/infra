output "registry" {
  value = {
    security_group_id = data.terraform_remote_state.network_infrastructure.outputs[var.output_key].security_group_id
    task_role_arn     = var.is_windows ? module.task_definition_windows[0].registry.task_role_arn : module.task_definition[0].registry.task_role_arn
  }
}

