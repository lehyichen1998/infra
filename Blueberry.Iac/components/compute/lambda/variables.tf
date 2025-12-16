variable "function_name" {
  description = "Unique name for your Lambda Function"
  type        = string
}

variable "ecr_repository_name" {
  description = "Name of the ECR repository to use for the Lambda function"
  type        = string
}

variable "ecr_image_tag" {
  description = "Tag of the ECR image to use for the Lambda function"
  type        = string
  default     = "latest"
}

variable "handler" {
  description = "Function entrypoint in your code"
  type        = string
  default     = "index.handler"
}

variable "timeout" {
  description = "Amount of time your Lambda Function has to run in seconds"
  type        = number
  default     = 30
}

variable "memory_size" {
  description = "Amount of memory in MB your Lambda Function can use at runtime"
  type        = number
  default     = 128
}

variable "environment_variables" {
  description = "A map of environment variables to pass to the lambda function"
  type        = map(string)
  default     = {}
}

variable "secret_arns" {
  description = "A list of secret arns that the lambda function can access"
  type        = list(string)
  default     = []
}

variable "architecture" {
  description = "Runtime architecture for the Lambda function"
  type        = string
  default     = "arm64"
}

variable "region" {
  description = "The region to deploy the lambda to. Defaults to null, using the provider region instead."
  type        = string
  default     = null
}

variable "create_lambda_url" {
  description = "Flag to control the creation of the Lambda function URL"
  type        = bool
  default     = false
}

variable "authorization_type" {
  description = "The authorization type for the Lambda function URL (valid values: 'NONE' or 'AWS_IAM')"
  type        = string
  default     = "AWS_IAM"
}

variable "cors_configuration" {
  description = "CORS configuration for the Lambda function URL. Set to null to disable CORS."
  type = object({
    allow_credentials = bool
    allow_origins     = list(string)
    allow_methods     = list(string)
    allow_headers     = list(string)
    expose_headers    = list(string)
    max_age           = number
  })
  default = {
    allow_credentials = false
    allow_origins     = ["*"]
    allow_methods     = ["*"]
    allow_headers     = ["*"]
    expose_headers    = ["*"]
    max_age           = 86400
  }
  nullable = true
}