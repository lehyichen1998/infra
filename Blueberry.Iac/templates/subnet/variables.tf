variable "vpc_id" {
  description = "VPC Id"
  type        = string
}

variable "route_table_name" {
  description = "Route table name"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone"
  type        = string
}

variable "cidr_block" {
  description = "Subnet CIDR block"
  type        = string
}

variable "subnet_name" {
  description = "Subnet name"
  type        = string
}

