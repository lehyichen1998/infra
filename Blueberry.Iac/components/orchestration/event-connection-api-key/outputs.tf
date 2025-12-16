output "registry" {
  value = {
    arn = aws_cloudwatch_event_connection.connection.arn
  }
}
