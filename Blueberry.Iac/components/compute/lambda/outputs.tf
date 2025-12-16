output "lambda_function" {
  description = "Lambda function details"
  value = {
    arn        = aws_lambda_function.lambda_function.arn
    name       = aws_lambda_function.lambda_function.function_name
    invoke_arn = aws_lambda_function.lambda_function.invoke_arn
    version    = aws_lambda_function.lambda_function.version
    region     = aws_lambda_function.lambda_function.region
  }
}

output "lambda_role" {
  description = "Lambda execution role details"
  value = {
    arn  = aws_iam_role.lambda_role.arn
    name = aws_iam_role.lambda_role.name
  }
}

output "function_url" {
  description = "URL of the Lambda function"
  value       = var.create_lambda_url ? aws_lambda_function_url.lambda_url[0].function_url : null
}