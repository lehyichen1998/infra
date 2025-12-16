variable "name" {
  description = "The name of the schedule"
  type        = string
}

variable "cluster_arn" {
  description = "ARN of the ECS cluster"
  type        = string
}

variable "role_arn" {
  description = "ARN of the IAM role for the scheduler"
  type        = string
}

variable "task_definition_arn" {
  description = "ARN of the ECS task definition"
  type        = string
}

variable "schedule_expression" {
  description = "Defines when the schedule will run"
  type        = string
  default     = "rate(1 hours)"
}

variable "state" {
  description = "The state of the schedule"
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
  description = "The maximum number of retry attempts"
  type        = number
  default     = 0
}

variable "maximum_event_age_in_seconds" {
  description = "The maximum event age in seconds"
  type        = number
  default     = 60
} 