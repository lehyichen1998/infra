output "schedule_name" {
  value = module.ecs_schedule.name
}

output "schedule_arn" {
  value = module.ecs_schedule.arn
}

output "scheduler_role_arn" {
  value = module.scheduler_iam.registry.arn
}

output "alarm_name" {
  description = "Name of the CloudWatch alarm (if enabled)"
  value       = var.enable_failure_alarm ? aws_cloudwatch_metric_alarm.schedule_failures[0].alarm_name : null
}

output "alarm_arn" {
  description = "ARN of the CloudWatch alarm (if enabled)"
  value       = var.enable_failure_alarm ? aws_cloudwatch_metric_alarm.schedule_failures[0].arn : null
} 