variable "vpc_name" {
  description = "VPC name"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "cidr_blocks" {
  description = "Subnet CIDR blocks"
  type        = list(string)
}

variable "create_alb_security_group" {
  description = "Whether to create an ALB security group"
  type        = bool
  default     = false
}
