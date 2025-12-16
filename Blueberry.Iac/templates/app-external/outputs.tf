output "registry" {
  value = {
    security_group_id = data.terraform_remote_state.network_infrastructure.outputs[var.output_key].security_group_id
  }
}
