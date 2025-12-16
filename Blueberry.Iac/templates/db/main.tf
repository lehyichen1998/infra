module "subnet_group" {
  source       = "../../components/data/subnet-group"
  project_name = var.project_name
  subnet_ids   = [data.terraform_remote_state.network_infrastructure.outputs[var.output_key].subnet_a_id, data.terraform_remote_state.network_infrastructure.outputs[var.output_key].subnet_b_id]
}

module "parameter_group" {
  source                      = "../../components/data/parameter-group"
  project_name                = var.project_name
  parameter_group_description = var.parameter_group_description
  replication_enabled         = var.replication_enabled
}

module "db_network" {
  source          = "../db-network"
  vpc_name        = var.vpc_name
  project_name    = var.project_name
  port            = var.port
  cidr_blocks     = var.cidr_blocks
  security_groups = var.security_groups
}

module "rds" {
  source                = "../../components/data/rds"
  project_name          = var.project_name
  allocated_storage     = var.allocated_storage
  identifier            = var.identifier
  max_allocated_storage = var.max_allocated_storage
  size                  = var.size
  user                  = var.user
  name                  = var.name
  multi_az              = var.multi_az
  security_group_id     = module.db_network.registry.security_group_id
  subnet_group_name     = module.subnet_group.registry.name
  parameter_group_name  = module.parameter_group.registry.name
  secret_name           = var.secret_name
  doppler_project_name  = var.doppler_project_name
  doppler_config        = var.doppler_config
  doppler_token         = var.doppler_token
  engine_version        = var.engine_version
}
