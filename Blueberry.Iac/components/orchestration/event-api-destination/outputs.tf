output "registry" {
  value = {
    arn = aws_cloudwatch_event_api_destination.api_destination.arn
  }
}
