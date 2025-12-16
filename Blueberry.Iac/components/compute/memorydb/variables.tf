variable "redis_name" {
  description = "Redis name that will be used to label all of the objects that will be created"
  type        = string
}

variable "redis_node_type" {
  description = "Redis Node Type"
  type        = string
}

variable "security_group_ids" {
  description = "List of Security Group Ids"
  type        = list(string)
}

variable "subnet_group_name" {
  description = "Subnet Group Name"
  type        = string
}

variable "redis_user_name" {
  description = "Redis User name to add to user groups and set up access level"
  type        = string
}
