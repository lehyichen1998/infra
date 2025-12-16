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
  validation {
    condition     = length(var.cidr_blocks) >= 3
    error_message = "At least 3 CIDR blocks must be provided."
  }
}

variable "environment" {
  description = "Environment"
  type        = string
}