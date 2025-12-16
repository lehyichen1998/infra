variable "project_name" {
  type        = string
  description = "Project Name"
}

variable "allocated_storage" {
  type        = number
  description = "Database Allocated Storage"
}

variable "identifier" {
  type        = string
  description = "Database Identifier"
}

variable "max_allocated_storage" {
  type        = number
  description = "Database Max Allocated Storage"
}

variable "size" {
  type        = string
  description = "Database Size"
}

variable "user" {
  type        = string
  description = "Database User"
}

variable "name" {
  type        = string
  description = "Database Name"
}

variable "multi_az" {
  type        = bool
  description = "Database Multi AZ"
}

variable "security_group_id" {
  type        = string
  description = "Database security group ID"
}

variable "subnet_group_name" {
  type        = string
  description = "Database subnet group name"
}

variable "parameter_group_name" {
  type        = string
  description = "Database parameter group name"
}

variable "secret_name" {
  description = "Name of the secret to save DB settings"
  type        = string
  default     = null
}

variable "doppler_project_name" {
  description = "Name of the Doppler project"
  type        = string
  default     = null
}

variable "doppler_config" {
  description = "Name of the Doppler config"
  type        = string
  default     = null
}

variable "doppler_token" {
  type        = string
  description = "The token to use to authenticate with Doppler"
  default     = ""
}

variable "engine_version" {
  type        = string
  description = "The engine version to use for the database"
  default     = "16.8"
}
