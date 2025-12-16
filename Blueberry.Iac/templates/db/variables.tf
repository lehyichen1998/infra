variable "project_name" {
  type        = string
  description = "Project name"
}

variable "vpc_name" {
  description = "VPC name"
  type        = string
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

variable "parameter_group_description" {
  type        = string
  description = "Database parameter group description"
}

variable "replication_enabled" {
  type        = string
  description = "Database Replication enabled toggle"
  default     = "0"
}

variable "port" {
  description = "Database port"
  type        = number
}

variable "cidr_blocks" {
  description = "CIDR blocks to whitelist"
  type        = list(string)
}

variable "security_groups" {
  description = "Security groups to whitelist"
  type        = list(string)
}

variable "network_infrastructure_bucket_name" {
  description = "Bucket name containing the network infrastructure state"
  type        = string
}

variable "output_key" {
  description = "Key for retrieving network remote state values"
  type        = string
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
