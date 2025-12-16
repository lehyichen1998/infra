variable "vpc_name" {
  description = "VPC name"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "port" {
  description = "DB port"
  type        = number
}

variable "cidr_blocks" {
  description = "Cidr blocks to whitelist"
  type        = list(string)
}

variable "security_groups" {
  description = "Security groups to whitelist"
  type        = list(string)
}
