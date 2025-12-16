output "registry" {
  value = {
    arn = aws_iam_role.event_api_invoke_role.arn
  }
}
