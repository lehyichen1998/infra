# Data source for ECR repository
data "aws_ecr_repository" "lambda_ecr" {
  name = var.ecr_repository_name
  region = var.region
}

resource "aws_lambda_function" "lambda_function" {
  function_name    = var.function_name
  role            = aws_iam_role.lambda_role.arn
  timeout         = var.timeout
  memory_size     = var.memory_size
  architectures   = [var.architecture]
  package_type    = "Image"
  region          = var.region

  image_config {
    command = [var.handler]
  }
  
  image_uri = "${data.aws_ecr_repository.lambda_ecr.repository_url}:${var.ecr_image_tag}"

  dynamic "environment" {
    for_each = var.environment_variables != null ? [var.environment_variables] : []
    content {
      variables = environment.value
    }
  }
}

# Lambda function URL for HTTP invocation
resource "aws_lambda_function_url" "lambda_url" {
  count              = var.create_lambda_url ? 1 : 0
  function_name      = aws_lambda_function.lambda_function.function_name
  authorization_type = var.authorization_type
  region = var.region

  dynamic "cors" {
    for_each = var.cors_configuration != null ? [var.cors_configuration] : []
    content {
      allow_credentials = cors.value.allow_credentials
      allow_origins     = cors.value.allow_origins
      allow_methods     = cors.value.allow_methods
      allow_headers     = cors.value.allow_headers
      expose_headers    = cors.value.expose_headers
      max_age           = cors.value.max_age
    }
  }
}

resource "aws_iam_role" "lambda_role" {
  name = var.region != null ? "${var.function_name}-${var.region}-role" : "${var.function_name}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_basic" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_iam_role_policy" "lambda_ecr_read" {
  name = var.region != null ? "${var.function_name}-${var.region}-ecr-read-policy" : "${var.function_name}-ecr-read-policy"
  role = aws_iam_role.lambda_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage",
          "ecr:BatchCheckLayerAvailability"
        ]
        Resource = "${data.aws_ecr_repository.lambda_ecr.arn}/*"
      }
    ]
  })
}

resource "aws_iam_role_policy" "lambda_get_secrets" {
  count = length(var.secret_arns) > 0 ? 1 : 0
  name  = var.region != null ? "${var.function_name}-${var.region}-get-secrets-policy" : "${var.function_name}-get-secrets-policy"
  role  = aws_iam_role.lambda_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = "secretsmanager:GetSecretValue"
        Resource = var.secret_arns
      }
    ]
  })
}
