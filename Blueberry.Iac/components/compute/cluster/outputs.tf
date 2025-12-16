output "registry" {
  value = {
    id = aws_ecs_cluster.ecs_cluster.id
  }
}
