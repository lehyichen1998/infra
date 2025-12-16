output "registry" {
  value = {
    arn = aws_lb_listener.https.arn
  }
}
