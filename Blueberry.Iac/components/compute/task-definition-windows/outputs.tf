output "registry" {
  value = {
    arn = aws_ecs_task_definition.task_definition.arn
    task_role_arn = module.ecs_task_role.registry.arn
  }
}
