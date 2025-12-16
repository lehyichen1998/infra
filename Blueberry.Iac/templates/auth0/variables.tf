variable "client_name" {
  description = "Auth0 client name"
  type        = string
}

variable "server_name" {
  description = "Auth0 resource server name"
  type        = string
}

variable "client_description" {
  description = "Description of the purpose of the Auth0 client"
  type        = string
}

variable "ui_domain" {
  description = "UI domain"
  type        = string
  default     = null
}

variable "api_domain" {
  description = "Token audience"
  type        = string
}

variable "auth0_domain" {
  description = "Auth0 domain"
  type        = string
}

variable "secret_name" {
  description = "Name of the secret to save Auth0 settings"
  type        = string
}

variable "api_scopes" {
  description = "List of API scopes"
  type        = list(string)
}

variable "action_name" {
  description = "Auth0 action name"
  type        = string
  default     = null
}

variable "runtime" {
  description = "Auth0 action runtime"
  type        = string
  default     = null
}

variable "code" {
  description = "Auth0 action code"
  type        = string
  default     = null
}

variable "callback_path" {
  description = "Callback path"
  type        = string
  default     = "/api/auth/callback"
}

variable "app_type" {
  description = "App type"
  type        = string
  default     = "regular_web"
}
