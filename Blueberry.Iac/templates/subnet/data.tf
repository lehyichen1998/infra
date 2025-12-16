data "aws_route_table" "route_table" {
  tags = {
    Name = var.route_table_name
  }
}
