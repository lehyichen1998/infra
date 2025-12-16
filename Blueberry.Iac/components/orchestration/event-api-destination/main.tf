resource "aws_cloudwatch_event_api_destination" "api_destination" {
  name                = var.name
  invocation_endpoint = var.invocation_endpoint
  http_method         = var.http_method
  connection_arn      = var.connection_arn
}
