variable "name" {
  description = "Name of the event bus"
  type        = string
}

variable "use_existing_event_bus" {
  description = "Whether to use an existing event bus"
  type        = bool
  default     = false
}
