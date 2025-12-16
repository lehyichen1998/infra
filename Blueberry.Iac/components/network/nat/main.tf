resource "aws_nat_gateway" "nat_gateway" {
  subnet_id         = var.subnet_id
  allocation_id     = var.elastic_ip_id
  connectivity_type = "public"
  tags = {
    Name = "${var.project_name}-nat-gateway"
  }
}

module "route" {
  source         = "../nat-route"
  route_table_id = var.route_table_id
  nat_gateway_id = aws_nat_gateway.nat_gateway.id
}

output "nat_gateway_id" {
  description = "The ID of the NAT Gateway"
  value       = aws_nat_gateway.nat_gateway.id
}