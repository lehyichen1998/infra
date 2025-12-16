output "public_subnet_id" {
  value = aws_subnet.public_subnet.id
}

output "private_subnet_id" {
  value = aws_subnet.private_subnet.id
}

output "nat_gateway_id" {
  value = aws_nat_gateway.nat.id
}

output "lambda_artifacts_bucket_name" {
  description = "Bucket for storing Lambda artifacts"
  value       = aws_s3_bucket.lambda_artifacts.bucket
}

output "registry" {
  value = {
    security_group_id     = module.security_group.registry.id
  }
}
