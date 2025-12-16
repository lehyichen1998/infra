variable "name" {
  description = "Name of the event rule"
  type        = string
}

variable "event_bus_name" {
  description = "Name of the event bus"
  type        = string
}

variable "event_pattern_source" {
  description = "Pattern of the source of the event"
  type        = string
}

variable "event_pattern_detail_type" {
  description = "Detail type of the event"
  type        = string
}

variable "target_arn" {
  description = "ARN of the target"
  type        = string
}

variable "role_arn" {
  description = "ARN of the role for the event rule"
  type        = string
}

variable "maximum_retry_attempts" {
  description = "Maximum number of retry attempts"
  type        = number
  default     = 0
}

variable "maximum_event_age_in_seconds" {
  description = "Maximum age of the event"
  type        = number
  default     = 60
}
