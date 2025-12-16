resource "aws_lb" "load_balancer" {
  name            = "${var.project_name}-alb"
  subnets         = var.subnet_ids
  security_groups = var.security_group_ids
  idle_timeout    = var.idle_timeout_seconds
}
