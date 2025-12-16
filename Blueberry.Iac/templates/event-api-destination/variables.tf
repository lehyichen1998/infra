variable "event_bus_name" {
  description = "Name of the event bus"
  type        = string
}

variable "connection_name" {
  description = "Name of the event connection"
  type        = string
}

variable "connection_api_key_name" {
  description = "Name to identify the event connection API key"
  type        = string
}

variable "connection_api_key_value" {
  description = "Value of the event connection API key"
  type        = string
}

variable "api_destination_name" {
  description = "Name of the event API destination"
  type        = string
}

variable "api_destination_invocation_endpoint" {
  description = "Invocation endpoint of the event API destination"
  type        = string
}

variable "api_destination_http_method" {
  description = "HTTP method of the event API destination"
  type        = string
}

variable "event_rule_name" {
  description = "Name of the event rule"
  type        = string
}

variable "event_pattern_source" {
  description = "Source of the event pattern for the event rule"
  type        = string
}

variable "event_pattern_detail_type" {
  description = "Detail type of the event pattern for the event rule"
  type        = string
}

variable "maximum_retry_attempts" {
  description = "Maximum retry attempts for the event rule"
  type        = number
  default     = 0
}

variable "event_schedule_name" {
  description = "Name of the event schedule"
  type        = string
}

variable "schedule_expression" {
  description = "Defines when the schedule will run"
  type        = string
  default     = "rate(1 hours)"
}

variable "event_schedule_state" {
  description = "The state of the event schedule"
  type        = string
  default     = "DISABLED"
}

variable "use_existing_event_bus" {
  description = "Whether to use an existing event bus"
  type        = bool
  default     = false
}

variable "event_role_arn" {
  description = "ARN of the event role"
  type        = string
  default     = null
}
