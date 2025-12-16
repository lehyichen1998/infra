module "subnet" {
  source            = "../../components/network/subnet"
  vpc_id            = var.vpc_id
  subnet_name       = var.subnet_name
  availability_zone = var.availability_zone
  cidr_block        = var.cidr_block
}

module "route_table_association" {
  source         = "../../components/network/route-table-association"
  subnet_id      = module.subnet.registry.id
  route_table_id = data.aws_route_table.route_table.id
}
