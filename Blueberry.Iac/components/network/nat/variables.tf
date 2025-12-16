variable "project_name" {
  description = "Project name that will be used to label all of the objects that will be created"
  type        = string
}

variable "route_table_id" {
  description = "Route table ID"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the nat gateway"
  type        = string
}

variable "elastic_ip_id" {
  description = "Elastic IP ID for the nat gateway"
  type        = string
  default     = null
}
