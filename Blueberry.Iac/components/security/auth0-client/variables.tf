variable "client_name" {
  description = "Auth0 client name"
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

variable "grant_types" {
  description = "Grant types"
  type        = list(string)
  default = [
    "authorization_code",
    "refresh_token"
  ]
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