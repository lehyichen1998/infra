data "aws_vpc" "vpc" {
  tags = {
    Name = var.vpc_name
  }
}

data "aws_internet_gateway" "internet_gateway" {
  tags = {
    Name = var.vpc_name
  }
}

module "route_table" {
  source       = "../../components/network/route-table"
  vpc_id       = data.aws_vpc.vpc.id
  project_name = var.project_name
}

module "nat_route_table" {
  source       = "../../components/network/route-table"
  vpc_id       = data.aws_vpc.vpc.id
  project_name = "${var.project_name}-nat"
}

module "security_group" {
  source       = "../../components/network/security-group"
  vpc_id       = data.aws_vpc.vpc.id
  project_name = var.project_name
}

module "alb_security_group" {
  source       = "../../components/network/security-group"
  vpc_id       = data.aws_vpc.vpc.id
  project_name = "${var.project_name}-alb"
  count        = var.create_alb_security_group ? 1 : 0
  ingress_ports = [
    {
      from_port       = 443
      to_port         = 443
      protocol        = "tcp"
      cidr_blocks     = ["0.0.0.0/0"]
      security_groups = []
    }
  ]
}

module "internet_gateway_route" {
  source         = "../../components/network/route"
  route_table_id = module.route_table.registry.id
  gateway_id     = data.aws_internet_gateway.internet_gateway.id
}

module "subnet_zone_a" {
  depends_on        = [module.route_table]
  source            = "../../templates/subnet"
  vpc_id            = data.aws_vpc.vpc.id
  subnet_name       = "${var.project_name}-subnet-a"
  availability_zone = "ap-southeast-2a"
  cidr_block        = var.cidr_blocks[0]
  route_table_name  = module.route_table.registry.name
}

module "subnet_zone_b" {
  depends_on        = [module.route_table]
  source            = "../../templates/subnet"
  vpc_id            = data.aws_vpc.vpc.id
  subnet_name       = "${var.project_name}-subnet-b"
  availability_zone = "ap-southeast-2b"
  cidr_block        = var.cidr_blocks[1]
  route_table_name  = module.route_table.registry.name
}

module "subnet_zone_c" {
  depends_on        = [module.nat_route_table]
  source            = "../../templates/subnet"
  vpc_id            = data.aws_vpc.vpc.id
  subnet_name       = "${var.project_name}-subnet-c"
  availability_zone = "ap-southeast-2a"
  cidr_block        = var.cidr_blocks[2]
  route_table_name  = module.nat_route_table.registry.name
}
