variable "resource_server_id" {
  description = "Auth0 resource server ID"
  type        = string
}

variable "api_scopes" {
  description = "List of API scopes"
  type        = list(string)
}
