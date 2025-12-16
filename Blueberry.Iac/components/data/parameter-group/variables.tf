variable "project_name" {
  type        = string
  description = "Project Name"
}

variable "parameter_group_description" {
  type        = string
  description = "DB parameter group description"
}

variable "replication_enabled" {
  type        = string
  description = "DB Replication enabled toggle"
  default     = "0"
}

