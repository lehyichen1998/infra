output "registry" {
  value = {
    arn = aws_secretsmanager_secret_version.secret_version.arn
    region = aws_secretsmanager_secret_version.secret_version.region
  }
}
