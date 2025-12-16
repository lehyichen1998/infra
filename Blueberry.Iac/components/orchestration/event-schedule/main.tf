resource "aws_scheduler_schedule" "schedule" {
  name = var.name

  flexible_time_window {
    mode = "OFF"
  }
  schedule_expression = var.schedule_expression
  state               = var.state

  target {
    arn      = var.target_arn
    role_arn = var.role_arn
    input    = var.input

    dynamic "eventbridge_parameters" {
      for_each = var.event_pattern_detail_type != null ? [1] : []
      content {
        detail_type = var.event_pattern_detail_type
        source      = var.event_pattern_source
      }
    }

    retry_policy {
      maximum_retry_attempts       = var.maximum_retry_attempts
      maximum_event_age_in_seconds = var.maximum_event_age_in_seconds
    }
  }
}
