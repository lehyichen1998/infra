variable "project_name" {
  description = "Project name that will be used to label all of the objects that will be created"
  type        = string
}

variable "schedule_name" {
  description = "Name of the schedule"
  type        = string
}

variable "ecs_cluster_arn" {
  description = "ARN of the ECS cluster"
  type        = string
}

variable "task_definition_arn" {
  description = "ARN of the ECS task definition"
  type        = string
}

variable "task_execution_role_arn" {
  description = "ARN of the ECS task execution role"
  type        = string
}

variable "task_role_arn" {
  description = "ARN of the ECS task role"
  type        = string
}

variable "schedule_expression" {
  description = "Schedule expression (cron or rate)"
  type        = string
  default     = "rate(1 hours)"
}

variable "schedule_state" {
  description = "State of the schedule (ENABLED or DISABLED)"
  type        = string
  default     = "ENABLED"
}

variable "launch_type" {
  description = "ECS launch type"
  type        = string
  default     = "FARGATE"
}

variable "platform_version" {
  description = "Platform version for Fargate"
  type        = string
  default     = "LATEST"
}

variable "subnet_ids" {
  description = "Subnet IDs for the ECS task"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security group IDs for the ECS task"
  type        = list(string)
}

variable "assign_public_ip" {
  description = "Whether to assign a public IP"
  type        = bool
  default     = false
}

variable "maximum_retry_attempts" {
  description = "Maximum retry attempts"
  type        = number
  default     = 2
}

variable "maximum_event_age_in_seconds" {
  description = "Maximum event age in seconds"
  type        = number
  default     = 3600
}

# CloudWatch Alarm variables
variable "enable_failure_alarm" {
  description = "Whether to create a CloudWatch alarm for failures"
  type        = bool
  default     = false
}

variable "alarm_actions" {
  description = "List of actions to execute when the alarm transitions into an ALARM state"
  type        = list(string)
  default     = []
}

variable "alarm_evaluation_periods" {
  description = "Number of consecutive periods the metric must breach threshold before alarming"
  type        = number
  default     = 1
}

variable "alarm_period_seconds" {
  description = "Period in seconds over which the statistic is applied"
  type        = number
  default     = 300
} 