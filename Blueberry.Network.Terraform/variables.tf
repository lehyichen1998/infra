variable "vpc_name" {
  description = "VPC name"
  type        = string
}

variable "prism_api_project_name" {
  description = "Project name for Prism API"
  type        = string
}

variable "prism_api_cidr_blocks" {
  description = "Subnet CIDR blocks for Prism API"
  type        = list(string)
}

variable "prism_ui_project_name" {
  description = "Project name for Prism UI"
  type        = string
}

variable "prism_ui_cidr_blocks" {
  description = "Subnet CIDR blocks for Prism UI"
  type        = list(string)
}

variable "perks_ui_project_name" {
  description = "Project name for Perks UI"
  type        = string
}

variable "perks_ui_cidr_blocks" {
  description = "Subnet CIDR blocks for Perks UI"
  type        = list(string)
}

variable "onboarding_api_project_name" {
  description = "Project name for Onboarding API"
  type        = string
}

variable "onboarding_api_cidr_blocks" {
  description = "Subnet CIDR blocks for Onboarding API"
  type        = list(string)
}

variable "onboarding_ui_project_name" {
  description = "Project name for Onboarding UI"
  type        = string
}

variable "onboarding_ui_cidr_blocks" {
  description = "Subnet CIDR blocks for Onboarding UI"
  type        = list(string)
}

variable "identity_project_name" {
  description = "Project name for Identity to be used in naming resources"
  type        = string
}

variable "identity_cidr_blocks" {
  description = "Subnet CIDR blocks for Identity"
  type        = list(string)
}

variable "dx_background_service_project_name" {
  description = "Project name for DX Background Service"
  type        = string
  default     = ""
}

variable "dx_background_service_cidr_blocks" {
  description = "Subnet CIDR blocks for DX Background Service"
  type        = list(string)
  default = []
}

variable "environment" {
  description = "The environment (e.g., dev, staging, production)"
  type        = string
}

variable "partners_rtte_consumer_project_name" {
  description = "Project name for Partners RTT Consumer"
  type        = string
}

variable "partners_rtte_consumer_cidr_blocks" {
  description = "Subnet CIDR blocks for Partners RTT Consumer"
  type        = list(string)
}

variable "perks_rtte_consumer_project_name" {
  description = "Project name for Perks RTT Consumer"
  type        = string
}

variable "perks_rtte_consumer_cidr_blocks" {
  description = "Subnet CIDR blocks for Perks RTT Consumer"
  type        = list(string)
}

variable "prism_price_alert_project_name" {
  description = "Project name for Prism Price Alert"
  type        = string
}

variable "prism_price_alert_cidr_blocks" {
  description = "Subnet CIDR blocks for Prism Price Alert"
  type        = list(string)
}

variable "payment_orchestration_api_project_name" {
  description = "Project name for Payment Orchestration Api"
  type        = string
}

variable "payment_orchestration_api_cidr_blocks" {
  description = "Subnet CIDR blocks for Payment Orchestration Api"
  type        = list(string)
}
