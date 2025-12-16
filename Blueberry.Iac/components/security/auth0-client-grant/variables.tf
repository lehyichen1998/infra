variable "api_identifier" {
  description = "API identifier"
  type        = string
}

variable "client_id" {
  description = "Client ID"
  type        = string
}

variable "scopes" {
  description = "Scopes"
  type        = list(string)
}