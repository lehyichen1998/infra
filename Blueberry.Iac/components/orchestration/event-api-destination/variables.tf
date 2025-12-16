variable "name" {
  description = "Name of the API Destination"
  type        = string
}

variable "invocation_endpoint" {
  description = "The URL endpoint to invoke as a target"
  type        = string
}

variable "http_method" {
  description = "HTTP Method"
  type        = string
}

variable "connection_arn" {
  description = "The ARN of the connection to use for the API destination"
  type        = string
}