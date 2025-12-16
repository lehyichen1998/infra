# ECS Scheduled Task Template
# This template creates a scheduled ECS task using EventBridge Scheduler

# Create scheduler IAM role
module "scheduler_iam" {
  source                  = "../../components/security/scheduler-ecs-iam"
  project_name            = var.project_name
  task_definition_arn     = var.task_definition_arn
  task_execution_role_arn = var.task_execution_role_arn
  task_role_arn           = var.task_role_arn
}

# Create the ECS schedule
module "ecs_schedule" {
  source              = "../../components/orchestration/ecs-schedule"
  name                = var.schedule_name
  cluster_arn         = var.ecs_cluster_arn
  role_arn            = module.scheduler_iam.registry.arn
  task_definition_arn = var.task_definition_arn
  schedule_expression = var.schedule_expression
  state               = var.schedule_state
  launch_type         = var.launch_type
  platform_version    = var.platform_version
  subnet_ids          = var.subnet_ids
  security_group_ids  = var.security_group_ids
  assign_public_ip    = var.assign_public_ip
  maximum_retry_attempts       = var.maximum_retry_attempts
  maximum_event_age_in_seconds = var.maximum_event_age_in_seconds
}

# Optional CloudWatch alarm for failures
resource "aws_cloudwatch_metric_alarm" "schedule_failures" {
  count               = var.enable_failure_alarm ? 1 : 0
  alarm_name          = "${var.schedule_name}-failed"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = var.alarm_evaluation_periods
  metric_name         = "FailedInvocations"
  namespace           = "AWS/Scheduler"
  period              = var.alarm_period_seconds
  statistic           = "Sum"
  threshold           = var.maximum_retry_attempts
  alarm_description   = "${var.schedule_name} failed after retries"
  treat_missing_data  = "notBreaching"

  dimensions = {
    ScheduleName = module.ecs_schedule.name
  }

  alarm_actions = var.alarm_actions
} 