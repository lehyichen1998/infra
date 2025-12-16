resource "aws_cloudwatch_event_bus" "messenger" {
  name  = var.name
  count = var.use_existing_event_bus ? 0 : 1
}

data "aws_cloudwatch_event_bus" "messenger" {
  name  = var.name
  count = var.use_existing_event_bus ? 1 : 0
}

locals {
  event_bus_arn  = var.use_existing_event_bus ? data.aws_cloudwatch_event_bus.messenger[0].arn : aws_cloudwatch_event_bus.messenger[0].arn
  event_bus_name = var.use_existing_event_bus ? data.aws_cloudwatch_event_bus.messenger[0].name : aws_cloudwatch_event_bus.messenger[0].name
}
