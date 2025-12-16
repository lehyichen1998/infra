variable "project_name" {
  description = "Project name"
  type        = string
}

variable "ecs_memory" {
  description = "ECS Memory"
  type        = number
}

variable "ecs_cpu" {
  description = "ECS CPU"
  type        = number
}

variable "secrets" {
  description = "The secrets to pass to the container"
  type        = map(string)
  default     = {}
}

variable "environment" {
  description = "The environment variables to pass to the container"
  type        = map(string)
  default     = {}
}

variable "aws_region" {
  description = "AWS region"
  type        = string
}