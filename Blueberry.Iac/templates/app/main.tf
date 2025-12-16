module "task_definition" {
  source                         = "../../components/compute/task-definition"
  project_name                   = var.project_name
  ecs_memory                     = var.ecs_memory
  ecs_cpu                        = var.ecs_cpu
  secrets                        = var.secrets
  environment                    = var.environment
  aws_region                     = var.aws_region
  datadog_api_secret_name        = var.datadog_api_secret_name
  datadog_environment            = var.datadog_environment
  count                          = var.is_windows ? 0 : 1
  disable_datadog                = var.disable_datadog
  ecs_task_execution_role_policy = var.ecs_task_execution_role_policy
}

module "task_definition_windows" {
  source       = "../../components/compute/task-definition-windows"
  project_name = var.project_name
  ecs_memory   = var.ecs_memory
  ecs_cpu      = var.ecs_cpu
  secrets      = var.secrets
  environment  = var.environment
  aws_region   = var.aws_region
  count        = var.is_windows ? 1 : 0
}

module "cluster" {
  source       = "../../components/compute/cluster"
  project_name = var.project_name
}

module "load_balancer" {
  source               = "../../components/ingress/load-balancer"
  project_name         = var.project_name
  security_group_ids   = [var.use_alb_security_group ? data.terraform_remote_state.network_infrastructure.outputs[var.output_key].alb_security_group_id : data.terraform_remote_state.network_infrastructure.outputs[var.output_key].security_group_id]
  subnet_ids           = [data.terraform_remote_state.network_infrastructure.outputs[var.output_key].subnet_a_id, data.terraform_remote_state.network_infrastructure.outputs[var.output_key].subnet_b_id]
  idle_timeout_seconds = var.alb_idle_timeout_seconds
}

module "certificate" {
  source    = "../../components/identity/certificate"
  domain    = var.domain
  subdomain = var.subdomain
  zone_id   = data.cloudflare_zone.zone.id
}

module "alb_cname_record" {
  source  = "../../components/identity/cname-record"
  name    = var.subdomain
  content = module.load_balancer.registry.dns_name
  zone_id = data.cloudflare_zone.zone.id
  proxied = var.cname_proxied
  fqdn    = "${var.subdomain}.${var.domain}"
}

module "dns_record" {
  source       = "../../components/identity/dns-record"
  subdomain    = var.subdomain
  alb_dns_name = module.load_balancer.registry.dns_name
  alb_zone_id  = module.load_balancer.registry.zone_id
  zone_id      = data.aws_route53_zone.zone.zone_id
}

module "listener" {
  depends_on      = [module.certificate]
  source          = "../../components/ingress/listener"
  alb_arn         = module.load_balancer.registry.arn
  certificate_arn = module.certificate.registry.arn
}

module "target_group" {
  source            = "../../components/ingress/target-group"
  project_name      = var.project_name
  vpc_id            = data.aws_vpc.vpc.id
  health_check_path = var.health_check_path
}

module "listener_rule" {
  source               = "../../components/ingress/listener-rule"
  listener_arn         = module.listener.registry.arn
  alb_target_group_arn = module.target_group.registry.arn
}

module "elastic_ip" {
  source = "../../components/network/elastic-ip"
}

module "nat_gateway" {
  depends_on     = [module.elastic_ip]
  source         = "../../components/network/nat"
  project_name   = var.project_name
  subnet_id      = data.terraform_remote_state.network_infrastructure.outputs[var.output_key].subnet_a_id
  route_table_id = data.terraform_remote_state.network_infrastructure.outputs[var.output_key].nat_route_table_id
  elastic_ip_id  = module.elastic_ip.registry.id
}

module "ecs" {
  depends_on              = [module.nat_gateway, module.task_definition_windows, module.task_definition]
  source                  = "../../components/compute/ecs"
  project_name            = var.project_name
  ecs_cluster_id          = module.cluster.registry.id
  ecs_task_definition_arn = var.is_windows ? module.task_definition_windows[0].registry.arn : module.task_definition[0].registry.arn
  ecs_minimum_instances   = var.ecs_minimum_instances
  ecs_subnet_ids          = [data.terraform_remote_state.network_infrastructure.outputs[var.output_key].subnet_c_id]
  ecs_security_group_ids  = [data.terraform_remote_state.network_infrastructure.outputs[var.output_key].security_group_id]
  alb_target_group_arn    = module.target_group.registry.arn
}
