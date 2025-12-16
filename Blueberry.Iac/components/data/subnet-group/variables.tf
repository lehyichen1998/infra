variable "project_name" {
  type        = string
  description = "Project Name"
}

variable "subnet_ids" {
  description = "Subnet IDs to add to the subnet group"
  type        = list(string)
}
