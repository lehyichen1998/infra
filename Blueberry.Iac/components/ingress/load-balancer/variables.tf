variable "project_name" {
  description = "Project name"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for the load balancer"
  type        = list(string)
}

variable "security_group_ids" {
  description = "List of security group IDs for the load balancer"
  type        = list(string)
}

variable "idle_timeout_seconds" {
  description = "Time in seconds that the connection is allowed to be idle"
  type        = number
  default     = 60
}
