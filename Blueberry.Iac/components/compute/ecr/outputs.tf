output "registry" {
  value = {
    repository_url = aws_ecr_repository.repository.repository_url
    name = aws_ecr_repository.repository.name
    region = aws_ecr_repository.repository.region
  }
}
