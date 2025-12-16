variable "project" {
  type        = string
  description = "The project to create the secret in"
}

variable "config" {
  type        = string
  description = "The config to create the secret in"
}

variable "name" {
  type        = string
  description = "The name of the secret"
}

variable "value" {
  type        = string
  description = "The value of the secret"
}

variable "doppler_token" {
  type        = string
  description = "The token to use to authenticate with Doppler"
  default     = ""
}
