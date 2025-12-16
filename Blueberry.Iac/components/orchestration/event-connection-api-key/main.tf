resource "aws_cloudwatch_event_connection" "connection" {
  name               = var.name
  authorization_type = "API_KEY"

  auth_parameters {
    api_key {
      key   = var.api_key_name
      value = var.api_key_value
    }
  }
}