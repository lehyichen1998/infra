variable "project_name" {
  description = "Project name that will be used to label all of the objects that will be created"
  type        = string
}

variable "ecs_cluster_id" {
  description = "ECS cluster ID"
  type        = string
}

variable "ecs_task_definition_arn" {
  description = "ECS task definition arn"
  type        = string
}

variable "ecs_minimum_instances" {
  description = "Minimum desired ecs instances"
  type        = string
}

variable "ecs_subnet_ids" {
  description = "Subnet IDs for the ecs service"
  type        = list(string)
}

variable "ecs_security_group_ids" {
  description = "Security group IDs for the ecs service"
  type        = list(string)
}

variable "enable_load_balancer" {
  description = "Whether or not to attach a load balancer to the ECS"
  type        = bool
  default     = true
}

variable "alb_target_group_arn" {
  description     = "ALB target group arn"
  type            = string
  default         = ""
}