resource "aws_scheduler_schedule" "schedule" {
  name = var.name

  flexible_time_window {
    mode = "OFF"
  }
  
  schedule_expression = var.schedule_expression
  state               = var.state

  target {
    arn      = "arn:aws:scheduler:::aws-sdk:ecs:runTask"
    role_arn = var.role_arn

    input = jsonencode({
      Cluster        = var.cluster_arn
      TaskDefinition = var.task_definition_arn
      LaunchType     = var.launch_type
      PlatformVersion = var.platform_version
      NetworkConfiguration = {
        AwsvpcConfiguration = {
          Subnets         = var.subnet_ids
          SecurityGroups  = var.security_group_ids
          AssignPublicIp  = var.assign_public_ip ? "ENABLED" : "DISABLED"
        }
      }
    })

    retry_policy {
      maximum_retry_attempts       = var.maximum_retry_attempts
      maximum_event_age_in_seconds = var.maximum_event_age_in_seconds
    }
  }
} 