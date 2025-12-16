output "registry" {
  value = {
    arn      = aws_lb_target_group.target_group.arn
  }
}
