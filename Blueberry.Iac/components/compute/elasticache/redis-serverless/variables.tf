variable "redis_name" {
  description = "Redis name that will be used to label all of the objects that will be created"
  type        = string
}

variable "engine_version" {
  description = "Main Engine Version"
  type        = string
}

variable "security_group_ids" {
  description = "List of Security Group Ids"
  type        = list(string)
}

variable "subnet_ids" {
  description = "List of Subnet Ids"
  type        = list(string)
}

variable "redis_user_name" {
  description = "Redis User name to add to user groups and set up access level"
  type        = string
}
