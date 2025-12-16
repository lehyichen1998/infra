resource "aws_cloudwatch_event_rule" "rule" {
  name           = var.name
  event_bus_name = var.event_bus_name

  event_pattern = jsonencode({
    source = [
      var.event_pattern_source
    ]
    detail-type = [
      var.event_pattern_detail_type
    ]
  })
}

resource "aws_cloudwatch_event_target" "target" {
  event_bus_name = var.event_bus_name
  rule           = aws_cloudwatch_event_rule.rule.name
  arn            = var.target_arn
  role_arn       = var.role_arn
  retry_policy {
    maximum_retry_attempts       = var.maximum_retry_attempts
    maximum_event_age_in_seconds = var.maximum_event_age_in_seconds
  }
}
