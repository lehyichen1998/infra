output "registry" {
  value = {
    name = aws_db_parameter_group.db_parameter_group.name
  }
}
