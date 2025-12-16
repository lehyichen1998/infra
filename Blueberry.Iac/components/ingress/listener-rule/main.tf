resource "aws_lb_listener_rule" "alb_listener_rule" {
  listener_arn = var.listener_arn

  action {
    type             = "forward"
    target_group_arn = var.alb_target_group_arn
  }

  condition {
    path_pattern {
      values = ["/*"]
    }
  }
}
