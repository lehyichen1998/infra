resource "aws_lb_target_group" "target_group" {
  name        = "${var.project_name}-alb-target-group"
  port        = 80
  protocol    = "HTTP"
  target_type = "ip"
  vpc_id      = var.vpc_id

  health_check {
    path = var.health_check_path
  }

  tags = {
    Name = "${var.project_name}-alb-target-group"
  }
}
