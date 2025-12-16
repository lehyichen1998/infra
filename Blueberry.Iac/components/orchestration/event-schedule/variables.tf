variable "name" {
  description = "The name of the schedule"
  type        = string
}

variable "target_arn" {
  description = "The ARN of the target"
  type        = string
}

variable "role_arn" {
  description = "The ARN of the role"
  type        = string
}

variable "schedule_expression" {
  description = "Defines when the schedule will run"
  type        = string
  default     = "rate(1 hours)"
}

variable "input" {
  description = "The input for the schedule"
  type        = string
  default     = null
}

variable "event_pattern_detail_type" {
  description = "The detail type for the event bridge pattern"
  type        = string
  default     = null
}

variable "event_pattern_source" {
  description = "The source for the event bridge pattern"
  type        = string
  default     = null
}

variable "maximum_retry_attempts" {
  description = "The maximum number of retry attempts"
  type        = number
  default     = 0
}

variable "maximum_event_age_in_seconds" {
  description = "The maximum number of event age in seconds"
  type        = number
  default     = 60
}

variable "state" {
  description = "The state of the schedule"
  type        = string
  default     = "DISABLED"
}
