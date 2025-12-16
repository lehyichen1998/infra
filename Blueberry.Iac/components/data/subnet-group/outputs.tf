output "registry" {
  value = {
    name = aws_db_subnet_group.db_subnet_group.name
  }
}
