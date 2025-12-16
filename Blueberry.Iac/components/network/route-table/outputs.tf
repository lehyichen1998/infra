output "registry" {
  value = {
    name = aws_route_table.route_table.tags["Name"]
    id   = aws_route_table.route_table.id
  }
}
