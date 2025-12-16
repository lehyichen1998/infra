variable "vpc_id" {
  description = "VPC Id"
  type        = string
}

variable "redis_name" {
  description = "Redis name that will be used to label all of the objects that will be created"
  type        = string
}

variable "engine_version" {
  description = "Main Engine Version"
  type        = string
}

variable "redis_serverless_subnet_cidr_prefix" {
  description = "subnets IP range"
  type    = string
}

variable "redis_serverless_subnet_cidr_block_a" {
  description = "subnet a cidr block"
  type    = string
}

variable "redis_serverless_subnet_cidr_block_b" {
  description = "subnet b cidr block"
  type    = string
}

variable "secret_name" {
  description = "Redis secret name"
  type        = string
}

variable "redis_user_name" {
  description = "Redis User name to add to user groups and set up access level"
  type        = string
}
