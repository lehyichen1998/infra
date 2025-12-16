output "registry" {
  value = {
    arn = aws_iam_role.scheduler_ecs_role.arn
  }
} 