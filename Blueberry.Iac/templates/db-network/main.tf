data "aws_vpc" "vpc" {
  tags = {
    Name = var.vpc_name
  }
}

module "security_group" {
  source       = "../../components/network/security-group"
  vpc_id       = data.aws_vpc.vpc.id
  project_name = "${var.project_name}-db"
  ingress_ports = [
    {
      from_port       = var.port
      to_port         = var.port
      protocol        = "tcp"
      cidr_blocks     = var.cidr_blocks
      security_groups = var.security_groups
  }]
}
