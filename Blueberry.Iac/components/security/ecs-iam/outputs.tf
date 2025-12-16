output "registry" {
  value = {
    arn = aws_iam_role.ecs_task_execution_role.arn
  }
}
