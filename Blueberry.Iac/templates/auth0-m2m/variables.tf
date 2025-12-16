variable "client_name" {
  description = "Client name"
  type        = string
}

variable "client_description" {
  description = "Client description"
  type        = string
}

variable "api_identifier" {
  description = "API identifier"
  type        = string
}

variable "scopes" {
  description = "Scopes"
  type        = list(string)
}

variable "client_endpoint" {
  description = "Client endpoint"
  type        = string
  default     = null
}

variable "secret_name" {
  description = "Secret name"
  type        = string
  default     = null
}

variable "auth0_domain" {
  description = "Auth0 domain"
  type        = string
  default     = null
}

variable "is_first_party" {
  description = "Is first party"
  type        = bool
  default     = null
}

variable "oidc_conformant" {
  description = "OIDC conformant"
  type        = bool
  default     = null
}