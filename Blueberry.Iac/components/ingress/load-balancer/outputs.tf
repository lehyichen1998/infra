output "registry" {
  value = {
    arn      = aws_lb.load_balancer.arn
    dns_name = aws_lb.load_balancer.dns_name
    zone_id  = aws_lb.load_balancer.zone_id
  }
}
